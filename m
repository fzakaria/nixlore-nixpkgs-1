From: "wulpine" <wulpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rotonda: 0.4.1 -> 0.4.2
Date: Sat, 21 Jun 2025 19:19:05 +0000
Message-ID: <418813.c2993731957@nixpkgs.nixlore.dev>
In-Reply-To: <418813@nixpkgs.nixlore.dev>
References: <418813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418813#issuecomment-2993731957
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/d1h26gn4b0j3gb0fi7lch378jxq05qbn-source.drv':
         specified: sha256-C8untp5qGLhqZYuSloxNNy6+KxfLpUGv0sfdL9jJS5M=
            got:    sha256-B2sdQr9PctWZBpDuatJkUApW5T98BQa4HiqL8+HHevY=
```
