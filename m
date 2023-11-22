From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pot: 2.6.6 -> 2.7.0
Date: Wed, 22 Nov 2023 20:37:27 +0000
Message-ID: <268484.rc1402690871@nixpkgs.nixlore.dev>
In-Reply-To: <268484.patch.cc522281d267@nixpkgs.nixlore.dev>
References: <268484@nixpkgs.nixlore.dev> <268484.patch.cc522281d267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268484#discussion_r1402690871
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pot/default.nix b/pkgs/applications/misc/pot/default.nix
> @@ -66,7 +68,7 @@ stdenv.mkDerivation rec {
>  
>      dontFixup = true;
>      outputHashMode = "recursive";
> -    outputHash = "sha256-PqdwoGPsu1j4sDTvBAguDhB2v1yaNWybluLiN37SDa4=";
> +    outputHash = "sha256-xl1dSrJ7o0Xn4QB2tRBB6U8gUIt3txTE+hyEJ1GIw1k=";

```suggestion
    outputHash = "sha256-xl1dSrJ7o0Xn4QB2tRBB6U8gUItltxTE+hyEJ1GIw1k=";
```
