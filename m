From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{o,p,q}*: migrate to pyproject = true
Date: Fri, 11 Jul 2025 20:20:43 +0000
Message-ID: <424370.rc2201773986@nixpkgs.nixlore.dev>
In-Reply-To: <424370.rc2201528574@nixpkgs.nixlore.dev>
References: <424370@nixpkgs.nixlore.dev> <424370.rc2201528574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424370#discussion_r2201773986
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
> @@ -26,7 +26,7 @@ in
>  py.pkgs.buildPythonApplication rec {
>    pname = "oci-cli";
>    version = "3.61.0";
> -  format = "setuptools";
> +  format = "pyproject";

Alright, I changed it.
