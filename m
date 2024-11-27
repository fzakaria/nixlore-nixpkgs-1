From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation, switch-to-configuration-ng, doc: improve NIXOS_LUSTRATE installation experience
Date: Wed, 27 Nov 2024 15:12:27 +0000
Message-ID: <349049.rc1860838275@nixpkgs.nixlore.dev>
In-Reply-To: <349049.patch.f2ad84dc9b5d@nixpkgs.nixlore.dev>
References: <349049@nixpkgs.nixlore.dev> <349049.patch.f2ad84dc9b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349049#discussion_r1860838275
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
> @@ -160,6 +160,12 @@ The first steps to all these are the same:
>      Refer to the `nixos-generate-config` step in
>      [](#sec-installation) for more information.
>  
> +    ::: {.note}
> +    The systemd initrd (`boot.initrd.systemd.enable`) cannot be used

There's an `option` markup that will eventually allow us to link to reference documentation for that option. Please use that.
