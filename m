From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] badlion-client: 3.15.0 -> 4.1.2
Date: Sat, 09 Dec 2023 14:27:33 +0000
Message-ID: <272828.r1773706426@nixpkgs.nixlore.dev>
In-Reply-To: <272828@nixpkgs.nixlore.dev>
References: <272828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272828#pullrequestreview-1773706426
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/rihxh7cgx2pd1a30gnix6b60zrvi98z8-BadlionClient.drv':
┃          specified: sha256-HqMgY9+Xnp4uSTWr//REZGv3p7ivwLX97vxGD5wqu9E=
┃             got:    sha256-qI/5eNgaDgyLC9NOrHaDkITZsYsBLTOyqzGwobUDKh8=
```

Seems you need to update the hash
