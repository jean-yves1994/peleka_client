import 'package:flutter_test/flutter_test.dart';
import 'package:peleka_client/features/shipments/data/location_repository.dart';

void main() {
  group('PlaceResult.fromJson', () {
    test('parses backend location payload with snake_case fields', () {
      final place = PlaceResult.fromJson({
        'place_id': 'place-123',
        'name': 'Kigali Convention Centre',
        'address': 'KG 2 Roundabout, Kigali, Rwanda',
        'lat': -1.9536,
        'lng': 30.0606,
        'types': ['establishment', 'point_of_interest'],
        'district': 'Gasabo',
        'sector': 'Kimihurura',
        'location_type': 'landmark',
        'source': 'known_location',
        'confidence': 0.98,
        'verification_required': false,
        'accuracy_meters': 8.5,
      });

      expect(place.placeId, 'place-123');
      expect(place.name, 'Kigali Convention Centre');
      expect(place.lat, closeTo(-1.9536, 0.000001));
      expect(place.lng, closeTo(30.0606, 0.000001));
      expect(place.types, contains('point_of_interest'));
      expect(place.district, 'Gasabo');
      expect(place.sector, 'Kimihurura');
      expect(place.locationType, 'landmark');
      expect(place.source, 'known_location');
      expect(place.confidence, 0.98);
      expect(place.verificationRequired, isFalse);
      expect(place.accuracyMeters, 8.5);
    });

    test('accepts camelCase identifiers and numeric strings', () {
      final place = PlaceResult.fromJson({
        'placeId': 'google-place-456',
        'name': 'Kigali',
        'address': 'Kigali, Rwanda',
        'lat': '-1.9441',
        'lng': '30.0619',
      });

      expect(place.placeId, 'google-place-456');
      expect(place.lat, closeTo(-1.9441, 0.000001));
      expect(place.lng, closeTo(30.0619, 0.000001));
      expect(place.verificationRequired, isTrue);
    });

    test('uses safe defaults for optional or missing fields', () {
      final place = PlaceResult.fromJson({
        'name': 'Unspecified place',
        'address': '',
      });

      expect(place.lat, 0);
      expect(place.lng, 0);
      expect(place.types, isEmpty);
      expect(place.verificationRequired, isTrue);
      expect(place.placeId, isNull);
    });
  });

  group('PlaceResult.toMap', () {
    test('serializes the location using the backend field names', () {
      const place = PlaceResult(
        placeId: 'place-789',
        name: 'Kigali Heights',
        address: 'KG 7 Avenue, Kigali, Rwanda',
        lat: -1.9530,
        lng: 30.0920,
        district: 'Gasabo',
        sector: 'Kimihurura',
        locationType: 'building',
        source: 'google_places',
        confidence: 0.9,
        verificationRequired: true,
        accuracyMeters: 5,
      );

      final json = place.toMap();

      expect(json['place_id'], 'place-789');
      expect(json['location_type'], 'building');
      expect(json['verification_required'], isTrue);
      expect(json['accuracy_meters'], 5);
      expect(json['lat'], -1.9530);
      expect(json['lng'], 30.0920);
    });
  });
}
