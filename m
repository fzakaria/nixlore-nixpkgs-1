From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authentik: 2024.6.4 -> 2024.12.1
Date: Mon, 23 Dec 2024 09:05:45 +0000
Message-ID: <363930.c2559254170@nixpkgs.nixlore.dev>
In-Reply-To: <363930@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930#issuecomment-2559254170
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me this doesn't build:
```
error: hash mismatch in fixed-output derivation '/nix/store/da3jgr1vc162wxqs51x2pjwcspm4rnw4-authentik-website-2024.12.0.drv':
        likely URL: (unknown)
         specified: sha256-o65h+6fUp6j98QwJmgezDg1cFlc3PAZM2xxv4++G7Vo=
            got:    sha256-YvuFxo9z2qIBdiVwVILLhyjRl2Czcv7wHHDqe1UzVTM=
```
