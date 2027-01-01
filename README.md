# FastGo Courier — Full Starter v1

This is a consolidated Flutter **starter/prototype** for the planned FastGo Courier app.

## Included UI modules
- Bangla-first login and registration
- Customer, Merchant, Rider role selection
- Separate Admin login entry
- OTP entry screen (demo only)
- Customer / Merchant / Rider dashboard shells
- Parcel booking form
- Parcel tracking screen with sample records
- Admin overview and parcel list
- Admin rider list and assign-rider screen
- Rider delivery request screen
- Rider and Merchant accounting summary screens
- Basic profile screen

## Important production limitations
This ZIP is NOT a finished, deployable courier platform. It contains demo UI and sample in-memory data only.
It does NOT send SMS OTP, create real accounts, persist parcels, show live GPS, send push notifications,
process payments, calculate real COD settlements, export real reports, or securely authenticate Admin.

To go live, you must create and configure:
1. Firebase project (Authentication phone sign-in + Cloud Firestore).
2. Server-side role permissions (Admin role must never be granted from public registration).
3. SMS/OTP provider and billing/configuration.
4. Maps/location API and rider location consent/permissions.
5. Push notification setup.
6. Payment/COD reconciliation and audit log backend.
7. Privacy policy, terms, data retention, security rules, backups and testing.

## Firestore collections (suggested)
- users/{uid}: name, phone, role, verificationStatus, createdAt
- merchants/{uid}: businessName, nidVerificationStatus, address
- riders/{uid}: riderCode, online, rating, deliveryStats, nidVerificationStatus
- parcels/{parcelId}: sender, receiver, pickup, delivery, status, merchantId, riderId, codAmount, deliveryCharge, timestamps
- parcelEvents/{eventId}: parcelId, status, actorId, note, createdAt
- transactions/{transactionId}: partyType, partyId, parcelId, type, amount, status, reference, createdAt
- riderSettlements/{id}: riderId, earned, paid, due, period
- merchantSettlements/{id}: merchantId, codCollected, charges, paid, due, period

## Run locally
1. Install Flutter SDK and Android Studio.
2. Extract this ZIP.
3. Open a terminal in this folder.
4. Run `flutter pub get`
5. Run `flutter run`
6. To build an APK: `flutter build apk --release`

## Before any real launch
Have a qualified developer implement and test backend rules, authentication, accounting reconciliation,
security and privacy. Do not use the sample figures or demo login/OTP as real records.
