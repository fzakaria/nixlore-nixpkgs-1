From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 10 Nov 2023 13:37:50 +0000
Message-ID: <263048.rc1389403461@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1389368088@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1389368088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1389403461
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
> @@ -31,6 +31,9 @@ buildPythonPackage rec {
>        src = ./antlr4.patch;
>        antlr_jar = "${antlr4.out}/share/java/antlr-${antlr4.version}-complete.jar";
>      })
> +
> +    # https://github.com/omry/omegaconf/pull/1137
> +    ./0000-add-support-for-dataclasses_missing_type.patch

This is a custom patch on a different base.
The link is just referencing why this patch is necessary.
