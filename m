From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad-vpn: build from source, inherit mullvad version
Date: Fri, 24 Jul 2026 08:47:58 +0000
Message-ID: <414831.c5067962338@nixpkgs.nixlore.dev>
In-Reply-To: <414831@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831#issuecomment-5067962338
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building the desktop mullvad-vpn from source means that we no longer have the daemon in the same package, so the module will have to be updated to always use pkgs.mullvad and optionally enable mullvad-vpn. I'm updating it now.

The merge order will be:
- an update to 2026.3 for pkgs.mullvad
- this update, with the added module changes.
