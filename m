From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Sat, 08 Feb 2025 11:59:51 +0000
Message-ID: <379768.c2645232269@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#issuecomment-2645232269
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt my bad, I totally forgot about the commit messages. I am fine with either squashing or not. Although, I guess, the changes are big enough to keep the separate commits.

The "[commit conventions for `pkgs`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions)" want me to start the commits with a `(pkg-name):` prefix, but all the commits in this PR modify `pkgs/top-level/release-cuda.nix`, so I am not sure what would be the appropriate prefix in this case. I guess, I could prefix the 8 commits that mention specific packages to those packages, but that still leaves the 4 "generic" refactoring commits.

P.S.: looks like this requires a manual rebase anyway
