From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR crashes
Date: Wed, 19 Jun 2024 00:20:01 +0000
Message-ID: <276835.c2177291619@nixpkgs.nixlore.dev>
In-Reply-To: <276835@nixpkgs.nixlore.dev>
References: <276835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276835#issuecomment-2177291619
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out you were quite correct, my issue was not with NixOS but rather between my chair and keyboard. According to the [SteamVR for Linux FAQ page](https://help.steampowered.com/en/faqs/view/18A4-1E10-8A94-3DDA) SteamVR is incompatible with AMDVLK drivers. Removing AMDVLK from my system seems to have fixed the issue :facepalm:
