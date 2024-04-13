From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 13 Apr 2024 18:19:40 +0000
Message-ID: <303682.rc1564178408@nixpkgs.nixlore.dev>
In-Reply-To: <303682.rc1563583910@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.rc1563583910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1564178408
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -16,6 +17,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      hash = "sha256-HMK3sebq/9TuxHQ75+5UIMvN09cPWmq7TFBBwRY4X7o=";
>    };
>  
> +  patches = [

The upstream PR is at https://github.com/microsoft/vcpkg/pull/38159, although probably not yet in shape that upstream would accept.
