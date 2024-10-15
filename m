From: "fehnomenal" <fehnomenal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `'targetPlatforms' missing` when `nixos-rebuild` with `nixpkgs` >= `nixos-unstable` in flake
Date: Tue, 15 Oct 2024 19:05:57 +0000
Message-ID: <348832.c2414799417@nixpkgs.nixlore.dev>
In-Reply-To: <348832@nixpkgs.nixlore.dev>
References: <348832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348832#issuecomment-2414799417
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, exactly. If I understand correctly, they build a custom rust platform in the flake (from the oxalica overlay):

https://github.com/lilyinstarlight/nixos-cosmic/blob/a1e3c25b1d6fb0a88a5bbb61cc4bd502439a68ff/flake.nix#L20-L25
