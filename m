From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] intel-compute-runtime: 24.52.32224.5 -> 25.09.32961.5
Date: Fri, 21 Mar 2025 01:59:25 +0000
Message-ID: <390376.rc2006723064@nixpkgs.nixlore.dev>
In-Reply-To: <390376.patch.0c9c88073d52@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev> <390376.patch.0c9c88073d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376#discussion_r2006723064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
> @@ -22,24 +22,24 @@ let
> [...]
>    spirv-llvm-translator' = spirv-llvm-translator.override { inherit llvm; };
>  in
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "intel-graphics-compiler";
> -  version = "1.0.17384.11";
> +  version = "2.9.2";

We also want to stay on 2.8.3 https://github.com/intel/intel-graphics-compiler/releases/tag/v2.8.3
