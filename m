From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 13 Apr 2024 17:17:05 +0000
Message-ID: <303682.rc1564147453@nixpkgs.nixlore.dev>
In-Reply-To: <303682.rc1563583910@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.rc1563583910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1564147453
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -16,6 +17,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      hash = "sha256-HMK3sebq/9TuxHQ75+5UIMvN09cPWmq7TFBBwRY4X7o=";
>    };
>  
> +  patches = [

If those changes benefit users of imgui even for those who use vcpkg as their package managers, I would recommend also sending the patch to upstream vcpkg.
