From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation, switch-to-configuration-ng, doc: improve NIXOS_LUSTRATE installation experience
Date: Wed, 27 Nov 2024 15:13:55 +0000
Message-ID: <349049.rc1860840557@nixpkgs.nixlore.dev>
In-Reply-To: <349049.patch.f2ad84dc9b5d@nixpkgs.nixlore.dev>
References: <349049@nixpkgs.nixlore.dev> <349049.patch.f2ad84dc9b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349049#discussion_r1860840557
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
> @@ -231,10 +237,45 @@ The first steps to all these are the same:
> [...]
> +    system.
> +
> +    The commands below should work for:
> +
> +    - BIOS systems.
> +
> +    - UEFI systems where both the current system and NixOS mount the
> +      EFI System Partition on `/boot`, which both systemd-boot and

Please link to (at least somewhat) authoritative definitions of those technical terms; not every reader who may need these instructions will be familiar with those. Wikipedia is alright for me, ideally it would be the canonical upstream, but it should be something at all.

- UEFI
- ESP
- systemd-boot
