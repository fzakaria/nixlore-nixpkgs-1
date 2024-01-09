From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.rlax: fix build
Date: Tue, 09 Jan 2024 10:46:17 +0000
Message-ID: <275438.c1882836756@nixpkgs.nixlore.dev>
In-Reply-To: <275438@nixpkgs.nixlore.dev>
References: <275438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275438#issuecomment-1882836756
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not really easy to debug as I can't see the generated results in the build environment.
You can try to interactively run the build using [nix-develop-interactive.bash](https://github.com/imincik/nix-utils/blob/master/nix-develop-interactive.bash). Using this script you can manually run and re-run phases and you have full access to all files.

USAGE:
```
mkdir dev; cd dev
nix develop nixpkgs#<PACKAGE>
source nix-develop-interactive.bash
```
