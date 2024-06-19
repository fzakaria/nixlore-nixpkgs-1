From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils 2.41 -> 2.42
Date: Wed, 19 Jun 2024 17:23:59 +0000
Message-ID: <304035.c2179207960@nixpkgs.nixlore.dev>
In-Reply-To: <304035@nixpkgs.nixlore.dev>
References: <304035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304035#issuecomment-2179207960
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I cherry-picked this branch on top of `nixos-unstable` and did:

```console
$ nix build --keep-going -f nixos/release-combined.nix nixos.iso_gnome.x86_64-linux
```

Here is what I got:
```
/nix/store/h7p838lx3ys6z4ywdklqlgv8fswvrrbl-nixos-gnome-24.11pre56789.gfedcba-x86_64-linux.iso
```

I have uploaded it to https://binutils.cachix.org and pinned it: https://app.cachix.org/api/v1/cache/binutils/serve/h7p838lx3ys6z4ywdklqlgv8fswvrrbl/iso/nixos-gnome-24.11pre56789.gfedcba-x86_64-linux.iso

If someone wants to try booting that into a VM, I'd appreciate it. I'm going to build the AArch64 image now
