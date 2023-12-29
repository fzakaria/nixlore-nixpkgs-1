From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pdfminer-six: 20221105 -> 20231228
Date: Fri, 29 Dec 2023 09:51:56 +0000
Message-ID: <277440.rc1438123134@nixpkgs.nixlore.dev>
In-Reply-To: <277440.patch.d2e09b534bea@nixpkgs.nixlore.dev>
References: <277440@nixpkgs.nixlore.dev> <277440.patch.d2e09b534bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277440#discussion_r1438123134
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfminer-six/default.nix b/pkgs/development/python-modules/pdfminer-six/default.nix
> @@ -1,18 +1,20 @@
> [...]
>  , ocrmypdf
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pdfminer-six";
> -  version = "20221105";
> +  version = "20231228";
>    format = "setuptools";

Could you please replace this with `pyproject = true` to remove a legacy build?
Besides this, LGTM.
