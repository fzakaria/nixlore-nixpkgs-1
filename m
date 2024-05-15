From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: Add darwin support
Date: Wed, 15 May 2024 00:24:37 +0000
Message-ID: <308204.rc1600804400@nixpkgs.nixlore.dev>
In-Reply-To: <308204.rc1593164004@nixpkgs.nixlore.dev>
References: <308204@nixpkgs.nixlore.dev> <308204.rc1593164004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308204#discussion_r1600804400
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/generic.nix b/pkgs/applications/misc/parsec/generic.nix
> @@ -23,34 +23,58 @@
>  , vulkan-loader
>  , gnome
>  , zenity ? gnome.zenity
> +, darwin

This expression isn't using the `darwin` argument so it can be safely removed
