From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt: 0.5.0 -> 0.6.0
Date: Sun, 19 Nov 2023 05:28:07 +0000
Message-ID: <268392.c1817752393@nixpkgs.nixlore.dev>
In-Reply-To: <268392@nixpkgs.nixlore.dev>
References: <268392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268392#issuecomment-1817752393
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SebTM I believe the current plan is to merge https://github.com/NixOS/nixpkgs/pull/266650 in before the branch off (although the branch-off date is very close, so now that I think about it, I'm not 100% sure we'll merge it in time).

If branch-off happens before https://github.com/NixOS/nixpkgs/pull/266650 is merged in, would you be able to open this PR again against the new release-23.11 branch (and make sure not to change `pkgs/development/haskell-modules/hackage-packages.nix`, but instead add the source override in `pkgs/development/haskell-modules/configuration-common.nix`)?
