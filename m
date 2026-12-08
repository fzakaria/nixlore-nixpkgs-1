From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.grub2_coreboot: init
Date: Tue, 08 Dec 2026 15:54:35 +0000
Message-ID: <265418.c7522549803@nixpkgs.nixlore.dev>
In-Reply-To: <265418@nixpkgs.nixlore.dev>
References: <265418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265418#issuecomment-7522549803
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet fails on
```
- Attribute `grub2_coreboot` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/by-name/gr/grub2_coreboot/package.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
```
but I don't think this is applicable / makes sense here.
