From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numworks-epsilon: 15.5.0 -> 22.2.0
Date: Fri, 07 Jun 2024 23:01:28 +0000
Message-ID: <291454.rc1631768667@nixpkgs.nixlore.dev>
In-Reply-To: <291454.rc1622852913@nixpkgs.nixlore.dev>
References: <291454@nixpkgs.nixlore.dev> <291454.rc1622852913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291454#discussion_r1631768667
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/numworks-epsilon/default.nix b/pkgs/applications/science/math/numworks-epsilon/default.nix
> @@ -31,18 +32,13 @@ stdenv.mkDerivation rec {
>      python3
>      imagemagick
>      gcc-arm-embedded
> +    python311Packages.lz4

Done
