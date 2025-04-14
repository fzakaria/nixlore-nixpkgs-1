From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ostree: 2024.10 -> 2025.2
Date: Mon, 14 Apr 2025 06:26:53 +0000
Message-ID: <302813.rc2041489743@nixpkgs.nixlore.dev>
In-Reply-To: <302813.patch.8765133f17ba@nixpkgs.nixlore.dev>
References: <302813@nixpkgs.nixlore.dev> <302813.patch.8765133f17ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302813#discussion_r2041489743
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostree/package.nix b/pkgs/by-name/os/ostree/package.nix
> @@ -65,15 +64,19 @@ stdenv.mkDerivation rec {
>    ];
>  
>    src = fetchurl {
> -    url = "https://github.com/ostreedev/ostree/releases/download/v${version}/libostree-${version}.tar.xz";
> -    sha256 = "sha256-VOM4fe4f8WAxoGeayitg2pCrf0omwhGCIzPH8jAAq+4=";
> +    url = "https://github.com/ostreedev/ostree/releases/download/v${finalAttrs.version}/libostree-${finalAttrs.version}.tar.xz";
> +    sha256 = "sha256-8kSkCMkJmYp3jhJ/zCLBtQK00BPxXyaUj0fMcv/i7vQ=";

this should be `hash` if you are doing this refactor already
