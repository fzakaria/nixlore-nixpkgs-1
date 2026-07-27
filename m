From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad-vpn: build from source, inherit mullvad version
Date: Mon, 27 Jul 2026 14:58:27 +0000
Message-ID: <414831.c5092942303@nixpkgs.nixlore.dev>
In-Reply-To: <414831@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831#issuecomment-5092942303
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be good to go now. I've tested the manual and the module again, and `pkgs.mullvad` has the same output.

Couple things for the future:
- We should bundle the systemd services with `pkgs.mullvad` so we don't have to recreate them in the module.
- We should make sure macOS and cross works properly across both packages.
