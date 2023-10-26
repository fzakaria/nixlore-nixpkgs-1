From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 15:51:00 +0000
Message-ID: <263048.rc1373392868@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372752419@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372752419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1373392868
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

Hm, there's a new one.
I'll try it out. https://github.com/facebookresearch/fairseq/pull/5359
