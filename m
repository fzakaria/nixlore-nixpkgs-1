From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Thu, 15 May 2025 22:30:31 +0000
Message-ID: <402220.c2885193326@nixpkgs.nixlore.dev>
In-Reply-To: <402220@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#issuecomment-2885193326
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GE-Proton runners are working as expected, even with the experimental Wayland/HDR options. No issues I could identify.

UMU runners (with no prior setup excluding having `umu-launcher` installed in the config.nix) have an 'onboarding' issue. To get it working as intended, you have to first create an UMU prefix of an existing game and run it so it downloads the latest UMU and places it in `~/.steam/steam/compatibilitytools.d`. Afterward, you'll be able to add something like Battle.net with the downloaded runner. In my case, UMU-Proton-9.0-4e. You cannot use the UMU-Proton Latest runner for Battle.net/EA App/Epic Games/Ubisoft Connect until after you install it with the specific runner it downloaded.
