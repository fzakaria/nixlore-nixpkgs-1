From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.176.1 -> 0.176.2
Date: Thu, 06 Mar 2025 22:18:51 +0000
Message-ID: <387735.rc1984128296@nixpkgs.nixlore.dev>
In-Reply-To: <387735.rc1984125734@nixpkgs.nixlore.dev>
References: <387735@nixpkgs.nixlore.dev> <387735.rc1984125734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387735#discussion_r1984128296
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -125,12 +131,12 @@ rustPlatform.buildRustPackage rec {
>  
>    # Dynamically link WebRTC instead of static
>    postPatch = ''
> -    substituteInPlace ../${pname}-${version}-vendor/webrtc-sys-*/build.rs \
> +    substituteInPlace ../${finalAttrs.pname}-${finalAttrs.version}-vendor/webrtc-sys-*/build.rs \

Thanks, fixed !
