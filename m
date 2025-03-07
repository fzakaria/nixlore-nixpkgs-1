From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] hydrus: 609 -> 612, move to by-name, fix on darwin
Date: Fri, 07 Mar 2025 15:17:02 +0000
Message-ID: <387547.rc1985247287@nixpkgs.nixlore.dev>
In-Reply-To: <387547.rc1985079546@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev> <387547.rc1985079546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547#discussion_r1985247287
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix
> @@ -142,6 +143,11 @@ python3Packages.buildPythonApplication rec {
>      runHook postCheck
>    '';
>  
> +  __darwinAllowLocalNetworking = true;

Ultimately, I had to disable the tests. Hence, I have now removed `__darwinAllowLocalNetworking`.
