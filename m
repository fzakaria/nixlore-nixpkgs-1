From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.8.1 -> 1.9.0
Date: Sat, 24 Feb 2024 22:00:46 +0000
Message-ID: <287805.rc1501704151@nixpkgs.nixlore.dev>
In-Reply-To: <287805.patch.36e51d7cbfc9@nixpkgs.nixlore.dev>
References: <287805@nixpkgs.nixlore.dev> <287805.patch.36e51d7cbfc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287805#discussion_r1501704151
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
> @@ -11,19 +11,16 @@
> [...]
>  
> -let
> -  wlroots = wlroots_0_16;
> -in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "sway-unwrapped";
> -  version = "1.8.1";
> +  version = "1.9-rc3";

```suggestion
  version = "1.9";
```
