From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numworks-epsilon: 15.5.0 -> 22.2.0
Date: Fri, 31 May 2024 19:08:19 +0000
Message-ID: <291454.rc1622852913@nixpkgs.nixlore.dev>
In-Reply-To: <291454.patch.07509a06adfc@nixpkgs.nixlore.dev>
References: <291454@nixpkgs.nixlore.dev> <291454.patch.07509a06adfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291454#discussion_r1622852913
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/numworks-epsilon/default.nix b/pkgs/applications/science/math/numworks-epsilon/default.nix
> @@ -31,18 +32,13 @@ stdenv.mkDerivation rec {
>      python3
>      imagemagick
>      gcc-arm-embedded
> +    python311Packages.lz4

```suggestion
    python3.pkgs.lz4
```
