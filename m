From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libiodbc
Date: Thu, 13 Feb 2025 10:02:18 +0000
Message-ID: <381423.c2656088710@nixpkgs.nixlore.dev>
In-Reply-To: <381423@nixpkgs.nixlore.dev>
References: <381423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381423#issuecomment-2656088710
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git bisect is blaming this commit :)
```
commit aa1405b6e792e6cb110c46a732ae53e445fc0eaf
Author: Connor Baker <ConnorBaker01@gmail.com>
Date:   Fri Jan 3 23:18:02 2025 +0000

    stdenv: add no-broken-symlinks hook

 .../setup-hooks/no-broken-symlinks.sh              | 85 ++++++++++++++++++++++
 pkgs/stdenv/generic/default.nix                    |  1 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/no-broken-symlinks.sh
```
https://github.com/NixOS/nixpkgs/pull/370750
