From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `'targetPlatforms' missing` when `nixos-rebuild` with `nixpkgs` >= `nixos-unstable` in flake
Date: Tue, 15 Oct 2024 19:22:13 +0000
Message-ID: <348832.c2414828351@nixpkgs.nixlore.dev>
In-Reply-To: <348832@nixpkgs.nixlore.dev>
References: <348832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348832#issuecomment-2414828351
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please report to wherever your rustc comes from.  They should provide `targetPlatforms` and `badTargetPlatforms` attributes listing which platform doubles their rustc can build for.
