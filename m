From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: Steam; Add XDG Background Portal
Date: Sat, 07 Jun 2025 12:12:49 +0000
Message-ID: <412212.c2952415999@nixpkgs.nixlore.dev>
In-Reply-To: <412212@nixpkgs.nixlore.dev>
References: <412212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412212#issuecomment-2952415999
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. Are you on GNOME or KDE then (or atomic desktop?)? Because if you chose the GNOME desktop I think you can still repro the issue with the [detsys nix installer](https://github.com/DeterminateSystems/nix-installer?tab=readme-ov-file#determinate-nix-installer).

The new version of steam is in unstable now, so you could try with `nix run github:numtide/nixpkgs-unfree/nixos-unstable#steam`
