From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation, switch-to-configuration-ng, doc: improve NIXOS_LUSTRATE installation experience
Date: Fri, 29 Nov 2024 20:22:12 +0000
Message-ID: <349049.rc1863913423@nixpkgs.nixlore.dev>
In-Reply-To: <349049.rc1860838275@nixpkgs.nixlore.dev>
References: <349049@nixpkgs.nixlore.dev> <349049.rc1860838275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349049#discussion_r1863913423
X-GitHub-Login: tejing1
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

I assume you're referring to `[](#opt-boot.initrd.systemd.enable)` when you talk about the `option` markup? I couldn't find an example of anything else like that in use.
