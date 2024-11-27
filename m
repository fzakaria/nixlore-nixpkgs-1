From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation, switch-to-configuration-ng, doc: improve NIXOS_LUSTRATE installation experience
Date: Wed, 27 Nov 2024 15:12:50 +0000
Message-ID: <349049.rc1860838886@nixpkgs.nixlore.dev>
In-Reply-To: <349049.patch.f2ad84dc9b5d@nixpkgs.nixlore.dev>
References: <349049@nixpkgs.nixlore.dev> <349049.patch.f2ad84dc9b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349049#discussion_r1860838886
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
> @@ -231,10 +237,45 @@ The first steps to all these are the same:
> [...]
> +    The commands below should work for:
> +
> +    - BIOS systems.
> +
> +    - UEFI systems where both the current system and NixOS mount the
> +      EFI System Partition on `/boot`, which both systemd-boot and
> +      grub expect by default in NixOS, though grub can be configured
> +      differently. (Note that anything on the ESP will be removed in

Use `:::{.note}` markup for notes, not parentheses.
