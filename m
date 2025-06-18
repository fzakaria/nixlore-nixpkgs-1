From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] fctix5 packages and module update
Date: Wed, 18 Jun 2025 12:13:34 +0000
Message-ID: <417815.rc2154444938@nixpkgs.nixlore.dev>
In-Reply-To: <417815@nixpkgs.nixlore.dev>
References: <417815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417815#discussion_r2154444938
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -308,6 +308,9 @@ in
>        "inputMethod"
>        "fcitx"
>      ] "The fcitx module has been removed. Please use fcitx5 instead")
> +    (mkRemovedOptionModule [ "i18n" "inputMethod" "fcitx5" "plasma6Support" ] ''
> +      qt6 is the only one used for fcitx5-configtool now.
> +    '')

This should be put in the module itself for easier reference
