From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Wed, 02 Oct 2024 15:54:53 +0000
Message-ID: <345965.c2389032653@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-2389032653
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just got the same issue
```shell
error: hash mismatch in fixed-output derivation '/nix/store/xldxkrh87vnxpdm3si720c49771jmrva-dkjson-2.8.tar.gz.drv':
         specified: sha256-CfpgoEECteMiqwa51Zt6oPKcChnHVCFfikHzoWT5SUs=
            got:    sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=
error: 1 dependencies of derivation '/nix/store/86q933a9bmx1j2g1jg54vc7kha56y0b7-luajit2.1-dkjson-2.8-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z3q6mngf9c1k38jfbx31p3bqq9jnpris-luajit2.1-lua-lsp-0.1.0-2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6cpjpqa71ilqg8pwds1rpgy7455x6xfk-neovim-0.10.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/awda6q5jgjg4i5ka95xb3cx29jriygn5-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/17bhjhqg4npvzgdyx59g7qrmrsyslp1y-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/41zr82p1p7q3bsngrxnq9bn3iz5pgfbc-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/crv1gvdirj03819snnwbiq5bwlw8p9kf-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9aigyxf3qvnyv70ljh98iv26p619nc9s-nixos-system-nixos-24.11.20241001.27e30d1.drv' failed to build
┏━ 1 Errors: 
┃ error: hash mismatch in fixed-output derivation '/nix/store/xldxkrh87vnxpdm3si720c49771jmrva-dkjson-2.8.tar.gz.drv':
┃          specified: sha256-CfpgoEECteMiqwa51Zt6oPKcChnHVCFfikHzoWT5SUs=
┃             got:    sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=
```
