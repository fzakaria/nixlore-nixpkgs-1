From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mizani: 0.11.4 -> 0.12.0
Date: Wed, 31 Jul 2024 20:21:51 +0000
Message-ID: <331287.rc1699061943@nixpkgs.nixlore.dev>
In-Reply-To: <331287.rc1698700885@nixpkgs.nixlore.dev>
References: <331287@nixpkgs.nixlore.dev> <331287.rc1698700885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331287#discussion_r1699061943
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
> @@ -1,28 +1,34 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "mizani";
> -  version = "0.11.4";
> +  version = "0.12.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";

I deducted that from the diff: https://github.com/has2k1/mizani/commit/22b89a5a56000d5b13a851b12b98fc8afb4ce801#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R25-R26
