From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add OpenCL support
Date: Sat, 29 Jun 2024 13:11:58 +0000
Message-ID: <280482.rc1659819644@nixpkgs.nixlore.dev>
In-Reply-To: <280482.patch.eac595161a60@nixpkgs.nixlore.dev>
References: <280482@nixpkgs.nixlore.dev> <280482.patch.eac595161a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280482#discussion_r1659819644
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -12,6 +13,13 @@ stdenv.mkDerivation rec {
>      hash = "sha256-zvoN+8Sx6qpVg2JeRLOIH1ehfl3tFTv7r5wQZ44Qsbc=";
>    };
>  
> +  patches = [
> +    (substituteAll {
> +      src = ./opencl.patch;

Where is this patch coming from?
