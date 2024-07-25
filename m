From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 16.2.17 -> 16.2.19
Date: Thu, 25 Jul 2024 14:59:44 +0000
Message-ID: <329186.c2250592726@nixpkgs.nixlore.dev>
In-Reply-To: <329186@nixpkgs.nixlore.dev>
References: <329186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329186#issuecomment-2250592726
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is being sloppy again. Last time they just deleted a release, and now this:

```
error: hash mismatch in fixed-output derivation '/nix/store/3h7dxhp7zbgcw5pqx1w1x61mr5nhgpa6-Jmol-16.2.19-binary.tar.gz.drv':
         specified: sha256-Lpy5A7TWxSrBeGSsp+HlEXDrbkB840QZlvIeop6YUTw=
            got:    sha256-uOPRdTmEbU376G7a7om5UpBjemkN170PwGCskJY41HE=
error: 1 dependencies of derivation '/nix/store/gby7w7sf0l8dgb3cnwnrn2ybajg8pvl8-jmol-16.2.19.drv' failed to build
```
