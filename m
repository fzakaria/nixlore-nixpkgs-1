From: "TakodaS" <TakodaS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Fri, 12 Dec 2025 20:26:56 +0000
Message-ID: <392292.c3648037371@nixpkgs.nixlore.dev>
In-Reply-To: <392292@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#issuecomment-3648037371
X-GitHub-Login: TakodaS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to communicate with the expressvpn daemon from expressvpnctl, which times out. I ran this as the systemd service as provided and manually, which produced these errors:

```
[2025-12-12 20:18:03.581][827a][src/geolocationupdater.cpp:136][info] Requesting external ip update
[2025-12-12 20:18:03.581][48df][src/clientsdk_util.h:81][warning] Failed initFunc in SdkAdapter for type: "CSDKGeoLocation" with error: CredentialsInvalid code: 50
[2025-12-12 20:18:03.582][48df][builtin/logging.cpp:821][info] "SdkAdapter ctor stopwatch with type name CSDKGeoLocation" - 0 sec
[2025-12-12 20:18:03.582][827a][src/geolocationupdater.cpp:162][warning] fetchClientLocation failed with exception: "ClientSDK failure CredentialsInvalid, code: 50 [src/clientsdk_util.h:85]"
```
