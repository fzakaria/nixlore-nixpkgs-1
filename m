From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: provide multiple versions
Date: Sat, 06 Jan 2024 14:00:34 +0000
Message-ID: <276292.c1879696006@nixpkgs.nixlore.dev>
In-Reply-To: <276292@nixpkgs.nixlore.dev>
References: <276292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276292#issuecomment-1879696006
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronjanse Right now, I'm asking myself:
would it make sense to change this PR to a approach similar to this one: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/minecraft-servers/versions.json

I played around with it locally and it works.
Big advantage: having the versions in a json file, makes it easier to update the package with update scripts 🤔
What do you think?
Should I change this?

Edit: having a package set also would mean, we wouldn't have to touch the all-packages.nix file when adding a new version.
