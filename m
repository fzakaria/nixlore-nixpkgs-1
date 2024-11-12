From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.websockets: disable failing test
Date: Tue, 12 Nov 2024 15:14:42 +0000
Message-ID: <355409.r2429897809@nixpkgs.nixlore.dev>
In-Reply-To: <355409@nixpkgs.nixlore.dev>
References: <355409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355409#pullrequestreview-2429897809
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ nix build github:nixos/nixpkgs/refs/pull/355409/merge#python310Packages.websockets
$ ls -ld result
result -> /nix/store/391nir80scccfg6k97gaybk4k34l3dc8-python3.10-websockets-13.1

$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 355409"
--------- Report for 'x86_64-linux' ---------
8 packages built:
odoo15 odoo15.dist odoo16 odoo16.dist odoo17 odoo17.dist stig stig.dist
```

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
