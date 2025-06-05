From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: Enable ACPI_DEBUG
Date: Thu, 05 Jun 2025 07:07:03 +0000
Message-ID: <410324.c2943008973@nixpkgs.nixlore.dev>
In-Reply-To: <410324@nixpkgs.nixlore.dev>
References: <410324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410324#issuecomment-2943008973
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped some stuff, so `nixos-unstable-small` and `nixos-25.05-small` have this now, and you can also get a minimal ISO  e.g. by:
```bash
nix-store --realize -Q /nix/store/w4fb8cyjsg9pbpx57d4c9mpndzpyf04r-nixos-minimal-25.11pre810966.13188a62fae1-x86_64-linux.iso
```

I expect that `nixos-25.05` (and the ISO on web) should be there in another half-day, but no promises.
