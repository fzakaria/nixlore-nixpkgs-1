From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.llama-index: init at 0.9.13
Date: Fri, 15 Dec 2023 12:16:19 +0000
Message-ID: <273251.rc1427912046@nixpkgs.nixlore.dev>
In-Reply-To: <273251.patch.e201a3d5c380@nixpkgs.nixlore.dev>
References: <273251@nixpkgs.nixlore.dev> <273251.patch.e201a3d5c380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273251#discussion_r1427912046
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, nltk
> +, aiostream
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "llama-index";
> +  version = "0.9.13";
> +  format = "pyproject";

Could you please use `pyproject = true` instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
