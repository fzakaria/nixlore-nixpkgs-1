From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cloak-nvim: init at 2024-02-02
Date: Sun, 04 Feb 2024 16:57:53 +0000
Message-ID: <286119.c1925830399@nixpkgs.nixlore.dev>
In-Reply-To: <286119@nixpkgs.nixlore.dev>
References: <286119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286119#issuecomment-1925830399
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you run `nixpkgs-review pr 286119` ? the update apparently breaks other plugins:
 ```
error: hash mismatch in fixed-output derivation '/nix/store/83j02zl303gwwyz6f502k9jdhmi2la4v-spectre_oxi-2024-02-01-vendor.tar.gz.drv':
         specified: sha256-y2ZIgOApIShkIesXmItPKDO6XjFrG4GS5HCPncJUmN8=
            got:    sha256-wzd+LMl0x9AonpMZWKcGCBrpakvTE9kWxWJEVawrZSY=
```
alternatively just submit cloak-nvim related changes.
