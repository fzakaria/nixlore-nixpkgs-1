From: "fehnomenal" <fehnomenal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `'targetPlatforms' missing` when `nixos-rebuild` with `nixpkgs` >= `nixos-unstable` in flake
Date: Tue, 15 Oct 2024 18:41:59 +0000
Message-ID: <348832.c2414751142@nixpkgs.nixlore.dev>
In-Reply-To: <348832@nixpkgs.nixlore.dev>
References: <348832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348832#issuecomment-2414751142
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same problem. Seems to be related to COSMIC. If I disable it (`services.desktopManager.cosmic.enable = false;`) the error goes away.
