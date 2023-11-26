From: "bountygurl" <bountygurl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: superTuxKart: `irr_driver: Couldn't initialise irrlicht device`
Date: Sun, 26 Nov 2023 19:20:03 +0000
Message-ID: <269959.c1826873803@nixpkgs.nixlore.dev>
In-Reply-To: <269959@nixpkgs.nixlore.dev>
References: <269959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269959#issuecomment-1826873803
X-GitHub-Login: bountygurl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It worked with nixGL.
```
nix shell nixpkgs#superTuxKart
nix run --impure github:guibou/nixGL -- supertuxkart
```
