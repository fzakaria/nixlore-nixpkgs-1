From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] lomiri: OTA-4 update
Date: Wed, 31 Jan 2024 10:20:48 +0000
Message-ID: <284515.c1918808469@nixpkgs.nixlore.dev>
In-Reply-To: <284515@nixpkgs.nixlore.dev>
References: <284515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284515#issuecomment-1918808469
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aarch64 failure seems to be QSignalSpy flakiness:
```
/build/source/tests/integration/test-connectivity-api.cpp:358: Failure
Expected equality of these values:
  1
  flightModeSwitchSpy.size()
    Which is: 2
[  FAILED  ] TestConnectivityApi.WifiToggleTalksToUrfkill (742 ms)
```

Will check on my Aarch64 laptop in case it's consistently flaky, otherwise I'll merge.

Edit: Builds fine there.
