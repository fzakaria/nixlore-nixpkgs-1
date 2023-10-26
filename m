From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 16:57:30 +0000
Message-ID: <263048.rc1373474985@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372752419@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372752419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1373474985
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fairseq/default.nix b/pkgs/development/python-modules/fairseq/default.nix
> @@ -41,7 +42,8 @@ buildPythonPackage rec {
>      hash = "sha256-XX/grU5ljQCwx33miGoFc/7Uj9fZDtmhm4Fz7L4U+Bc=";
>    };
>  
> -  disabled = pythonOlder "3.7";
> +  # https://github.com/facebookresearch/fairseq/pull/5062

This is a bit too indev to add to nixpkgs, maybe another time.
https://github.com/omry/omegaconf/issues/1136
