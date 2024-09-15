From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 15 Sep 2024 03:13:02 +0000
Message-ID: <308097.c2351329258@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2351329258
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

20.11.0 introduced a bug in FaceTracking (Quest Pro) so launching with facetracking gives error 32 (connection error), can be avoided by just disabling it (Its been fixed, but will need to wait for new release); There is still the issue with some CUDA error (failed to transfer vulkan image to cuda frame generic error in external library).

The data from the headset is being sent and i can see it working in the SteamVR preview window but on the headset its a black image.
