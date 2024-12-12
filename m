From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Thu, 12 Dec 2024 21:44:33 +0000
Message-ID: <347797.rc1882928588@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.35af73d1d942@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.35af73d1d942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1882928588
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -115,6 +116,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  passthru.tests = {
> +    inherit (nixosTests) vpp;
> +  };
> +
>    meta = {
>      description = "Fast, scalable layer 2-4 multi-platform network stack running in user space";
>      homepage = "https://s3-docs.fd.io/vpp/${version}/";

Github won't let me make a comment lower down, but one last `with` nitpick for the `meta.maintainers` on line 127
