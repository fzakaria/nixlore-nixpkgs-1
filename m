From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual: 3.7.1 -> 4.0.0
Date: Wed, 16 Jul 2025 06:53:55 +0000
Message-ID: <424821.c3077143598@nixpkgs.nixlore.dev>
In-Reply-To: <424821@nixpkgs.nixlore.dev>
References: <424821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424821#issuecomment-3077143598
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package appears as broken since this commit.

```
cd nixpkgs
git checkout 30b23cd88ff8406e97d25ce07dad87c05c92e6b4
nix-build -I nixpkgs=. -A python312Packages.textual
```
=> Package ‘python3.12-textual-4.0.0’ in /home/sepal/Repos/hoh/nixpkgs/pkgs/development/python-modules/textual/default.nix:93 is marked as broken, refusing to evaluate.

The previous commit works fine:
```
git checkout 1840d4dbf07face79ee2fad40ae7759b54f9d978
