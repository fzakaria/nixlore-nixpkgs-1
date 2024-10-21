From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/configuration/wayland: add link to wiki page about Sway
Date: Mon, 21 Oct 2024 11:29:08 +0000
Message-ID: <349344.rc1808607230@nixpkgs.nixlore.dev>
In-Reply-To: <349344.patch.ff40e745b8f9@nixpkgs.nixlore.dev>
References: <349344@nixpkgs.nixlore.dev> <349344.patch.ff40e745b8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349344#discussion_r1808607230
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/wayland.chapter.md b/nixos/doc/manual/configuration/wayland.chapter.md
> @@ -28,4 +28,4 @@ able to share your screen, you might want to activate this option:
>  
>  and configure Pipewire using
>  [](#opt-services.pipewire.enable)
> -and related options.
> +and related options (see the [wiki page about Sway](https://wiki.nixos.org/wiki/Sway)).

This doesn't make sense to put here, the sway wiki isn't really relevant to pipewire.

It'd make more sense as an additional paragraph.
