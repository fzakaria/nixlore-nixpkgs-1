From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: networking/firewall.nix: pingLimit does not validate syntax
Date: Sun, 10 Dec 2023 19:02:24 +0000
Message-ID: <273395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273395
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/610a958b03fb660c282148b2a6e15d2f5e20b47a/nixos/modules/services/networking/firewall.nix#L148

Attempting to use pingLimit with nftables syntax but without nftables.enable results in an error on startup.

Suggest adding a validation check that captures the information [here](https://search.nixos.org/options?channel=unstable&show=networking.firewall.pingLimit&from=0&size=50&sort=alpha_asc&type=packages&query=pinglimit)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273395
