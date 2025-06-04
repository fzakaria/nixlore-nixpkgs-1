From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] viddy: 1.2.1 -> 1.3.0
Date: Wed, 04 Jun 2025 06:58:41 +0000
Message-ID: <413295.c2938842350@nixpkgs.nixlore.dev>
In-Reply-To: <413295@nixpkgs.nixlore.dev>
References: <413295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413295#issuecomment-2938842350
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ gh pr checkout 413295
$ nix build -L -f . viddy
viddy> patching script interpreter paths in /nix/store/qmwlzdaggw5q46z9jcqdvcjcnw2a3q6y-viddy-1.3.0-vendor.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/f62y01qq0rrkkkwzfl12wx3c0gjr45na-viddy-1.3.0-vendor.tar.gz.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-d/wmjvbTITpcGCrMVZrkUcCFPDdas2CDDPlIqoVBl9k=
```
