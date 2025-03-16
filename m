From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Sun, 16 Mar 2025 00:03:57 +0000
Message-ID: <389779.c2727069019@nixpkgs.nixlore.dev>
In-Reply-To: <389779@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#issuecomment-2727069019
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gives hash mismatch error
```
error: hash mismatch in fixed-output derivation '/nix/store/w0gavgxfrxi0dmgr23n04l3hshyrsgs1-source.drv':
         specified: sha256-NPfChSYXD25yd0lgBLOQSyy+ONuNSAVB+hPAdn8G7Ss=
            got:    sha256-mh55R0uTuPz86+dJNlHcgJP1KWXoBYi2p8NUCnu4gEo=
error: 1 dependencies of derivation '/nix/store/j62mvr4hxvn0qkhwl12nkzvhc5bibsip-python3.13-manimgl-1.7.2.drv' failed to build
```
