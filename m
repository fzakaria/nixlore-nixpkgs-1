From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.morph-browser: init at 1.1.0
Date: Tue, 23 Jan 2024 01:44:32 +0000
Message-ID: <262433.c1905141238@nixpkgs.nixlore.dev>
In-Reply-To: <262433@nixpkgs.nixlore.dev>
References: <262433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262433#issuecomment-1905141238
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly done, but:
- Patching-out always-enabled tests could be submitted upstream, but submissions relating to opting out of tests are stalled until upstream [decides on how to approach it w/r/t naming the CMake option](https://gitlab.com/ubports/development/core/history-service/-/merge_requests/39#note_1707114350).
- I want to test the fix to `X-Lomiri-Splash-Image` first before undrafting (only speculative, based on [staring](https://gitlab.com/ubports/development/core/lomiri-app-launch/-/blob/1a7a0ef6a8ab966b664f3515aba539b422f35849/liblomiri-app-launch/application-impl-legacy.cpp) at [code](https://gitlab.com/ubports/development/core/lomiri-app-launch/-/blob/1a7a0ef6a8ab966b664f3515aba539b422f35849/liblomiri-app-launch/application-info-desktop.cpp#L421)).

Edit: Splash: Speculative solution seems correct w/r/t what LAL sees & thinks, but I couldn't see the image being applied inside my test VM… But I also couldn't see it when the path was unchanged, so not sure what's up with that. Will revisit when running a real Lomiri shell on hardware again.
