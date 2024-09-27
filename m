From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 27 Sep 2024 00:20:56 +0000
Message-ID: <342749.rc1777871259@nixpkgs.nixlore.dev>
In-Reply-To: <342749.rc1768105337@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.rc1768105337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1777871259
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-keyfile/default.nix b/pkgs/development/python-modules/eth-keyfile/default.nix
> @@ -12,16 +12,18 @@
>  
>  buildPythonPackage rec {
>    pname = "eth-keyfile";
> -  version = "0.8.0";
> +  version = "0.8.1";
> +
>    pyproject = true;
> +

To keep it consistent between files.
