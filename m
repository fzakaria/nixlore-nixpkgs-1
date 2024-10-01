From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ezminc: unstable-2019-03-12 -> unstable-2023-10-06; unbreak
Date: Tue, 01 Oct 2024 00:08:23 +0000
Message-ID: <342963.rc1781969206@nixpkgs.nixlore.dev>
In-Reply-To: <342963.patch.797703d71225@nixpkgs.nixlore.dev>
References: <342963@nixpkgs.nixlore.dev> <342963.patch.797703d71225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342963#discussion_r1781969206
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/EZminc/default.nix b/pkgs/applications/science/biology/EZminc/default.nix
> @@ -1,30 +1,60 @@
> [...]
> +  gsl,
> +}:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "EZminc";
> -  version = "unstable-2019-03-12";
> +  version = "unstable-2023-10-06";

```suggestion
  version = "2.2.00-unstable-2023-10-06";
```
