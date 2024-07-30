From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Tue, 30 Jul 2024 14:41:08 +0000
Message-ID: <329721.c2258524789@nixpkgs.nixlore.dev>
In-Reply-To: <329721@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#issuecomment-2258524789
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed pkgsMusl for xar (and also pbzx), verified with
```
nix build --file . pkgsMusl.darwin.apple_sdk.MacOSX-SDK pkgsMusl.xar.tests
```
