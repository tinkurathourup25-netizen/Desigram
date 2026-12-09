DesiGram — Flutter + Appwrite starter
Owner: Tinku Rathour, Agra
Tagline: Apna App, Apni Bhasha, Apna Paisa
This source package is a runnable starter/MVP foundation, not a claim that every large social-network feature is already production-complete. It includes a colorful feed inspired by the supplied reference, email/password account creation and login through Appwrite, a first image-post flow, profile/logout, navigation, and an AI chat screen that calls a server-side Appwrite Function.
Included
lib/main.dart: Flutter app and colorful DesiGram UI.
functions/ai-proxy/: server-side AI proxy (Gemini first, optional OpenAI-compatible fallback).
appwrite-schema.json: starting database/bucket schema checklist.
build.sh: dependency setup and Android APK build helper.
Requirements
Flutter stable (Dart 3.3+), Android SDK / Android Studio, Java supported by your Flutter version.
An Appwrite Cloud project.
A public Appwrite Storage bucket and collections created using appwrite-schema.json.
An Appwrite Function deployed from functions/ai-proxy.
Existing project values
The project is prefilled with the Appwrite values previously supplied:
Endpoint: https://fra.cloud.appwrite.io/v1
Project ID: 6b0d56180010c4b7ac87
Database ID: 6b0d61420016465
If these values have changed, override them using --dart-define values in build.sh or environment variables.
Setup
Install Flutter and Android Studio; run flutter doctor. The first build.sh run generates the standard Android Gradle project if it is not present in the source ZIP.
In Appwrite Console, confirm the endpoint and project ID above.
Create the database with ID 6b0d61420016465.
Create collections and attributes from appwrite-schema.json. In the Appwrite Console, create indexes where appropriate (for example authorId, $createdAt, followerId, followingId, conversationId, userId). Ensure collection permissions are configured carefully; do not grant public write access.
Create a Storage bucket with ID media. For a first test, allow authenticated users to create files and public read only if you intend posts to be public. For private accounts, use authenticated access and signed/authorized file delivery instead.
Add Android internet permission (normally present in Flutter templates). Configure Appwrite Android platform with your actual Android application ID/package name. This starter package's package name is com.desigram.app; create that platform in Appwrite.
Deploy the ai-proxy folder as an Appwrite Function using a Node.js 20 runtime. Set the Function's execute access to authenticated users and add environment variables listed below.
Run ./build.sh.
AI API setup (do not put API keys in Flutter)
Create keys using the providers' official dashboards. A Gemini API free tier is available for eligible models and is subject to model-specific rate limits, availability, and policy changes. Free access is not unlimited and is not a production capacity guarantee.
Set these server-side Appwrite Function environment variables:
GEMINI_API_KEY — your Google AI Studio key (optional)
GEMINI_MODEL — optional, default gemini-2.5-flash
SECONDARY_AI_API_KEY — your second provider key (optional)
SECONDARY_AI_BASE_URL — provider's OpenAI-compatible base URL, e.g. https://api.groq.com/openai/v1 only if you use that provider
SECONDARY_AI_MODEL — provider model name
The proxy uses Gemini when configured; otherwise it tries the secondary OpenAI-compatible provider. You said you already have two AI APIs, but their provider names and key values were not included in this chat, so this package leaves secure environment-variable slots for them. Never send API keys in chat or commit them to GitHub. Put keys only in Appwrite Function environment settings. If you want to use your own two APIs, set their actual base URL and model name in the Function variables.
Official Gemini API information: https://ai.google.dev/gemini-api/docs/pricing
Official Appwrite free plan information: https://appwrite.io/docs/advanced/billing/free
Build
chmod +x build.sh
./build.sh
The script produces build/app/outputs/flutter-apk/app-release.apk if the Android toolchain is installed and configured.
Important implementation status
The UI is an initial working foundation. The following need additional implementation and live testing before public launch: video upload/transcoding and Reels playback, Stories lifecycle, real-time direct/group chat, voice notes/calls, push notifications, moderation/reporting, private-account follow approvals, full search, creator payouts/wallet settlement, referral/partner commissions, admin dashboard, analytics, rate limiting, abuse prevention, data deletion/export, legal/privacy/child-safety compliance, and load testing.
The requested AI quota idea (5 generated photos/day, 1 video link/day, 1 music link/day, free text Q&A) is a product rule, not automatically granted by free APIs. The image/video/music generation providers and costs/quotas must be selected and enforced server-side before enabling those promises. This starter only wires AI text chat through the proxy.
Do not launch with demo permissions or test credentials. Complete security rules, privacy policy, terms, age-appropriate safeguards, content reporting, copyright handling, backups, and production monitoring first.
Monetization and creator earnings (updated policy)
Core social features are intended to be free for users. This includes account access, profiles, follows, posts, stories, Reels viewing, likes, comments, sharing, saves, messaging, and search. These features still create real hosting, storage, moderation, and bandwidth costs.
No blanket 50/50 split applies to ordinary social features or creator earnings.
Proposed creator policy: pay 100% of creator-attributable finalized net revenue to the creator. This is not a promise that every user will earn money; payment depends on eligible revenue actually received and finalized, after unavoidable third-party fees, taxes, refunds, and chargebacks.
The platform's own revenue sources are its own clearly labeled ad inventory and the AI-only premium described below. Ads are not allowed to reduce the creator's disclosed share of creator-attributable revenue.
Minimum withdrawal is configured as ₹50. This is only a threshold setting; a real wallet ledger, identity checks, tax handling, fraud controls, payout provider, and settlement reconciliation are required before money can be paid.
referral_rewards.enabled remains false until anti-fraud, eligibility, terms, and a real payout provider are implemented.
AdMob values are placeholders. Real ads require an approved account, app/ad-unit IDs, consent/privacy setup, and policy review. Use test ads during development.
AI pricing and free-use rule
The 50% premium applies only to paid AI generation features: a proposed 50% markup over the measured provider cost. It is not a cut from creator earnings and is not applied to social features.
Requested free allowances remain: 5 AI images/day, 1 AI video job/link/day, 1 AI music job/link/day, and free text Q&A subject to provider rate limits and abuse controls.
The AI free tier is not unlimited or guaranteed. Provider quotas, pricing, and availability can change.
Enforce quotas, measured cost, purchase confirmation, daily global budget caps, and per-user rate limits on the server. Never trust client-side counters or expose provider API keys in the mobile app.
The included AI proxy currently implements text chat only. Image/video/music generation needs providers that actually support those modalities and additional server functions, billing, and moderation.
Google Play / ad-network readiness
A 1% UI change does not make a lookalike app policy-safe. DesiGram must have its own brand, visual assets, navigation details, original product value, and accurate store listing. Do not use Instagram's name/logo/trade dress or imply affiliation. Implement UGC terms, report/block, moderation, privacy disclosures, child safety, and data deletion before launch. Ads must be clearly distinguishable and dismissible where appropriate; never incentivize ad clicks or generate artificial impressions.
API keys: how to connect your two Google Cloud-created APIs
Do not paste API key values into ChatGPT, README, GitHub, Flutter source, or screenshots. Share only:
the API/provider product name (for example, Vertex AI, Gemini API, or another Google Cloud service),
the API endpoint/base URL (not a URL containing a key),
the model or service name,
whether each key is for text, image, video, or audio.
Put the secret values into Appwrite Function environment variables or Google Secret Manager. Google Cloud API keys and Vertex AI service-account credentials are not interchangeable; the correct integration depends on which Google Cloud product/endpoint was enabled. Keep the secret server-side and restrict it by API/service and environment.
