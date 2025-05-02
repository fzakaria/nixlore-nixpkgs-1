From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 02 May 2025 22:48:13 +0000
Message-ID: <306767.rc2072218888@nixpkgs.nixlore.dev>
In-Reply-To: <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2072218888
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  roms = [
> +    "ntsc-final"
> +    "pal-final"
> +    "jpn-final"
> +  ];
> +in
> +assert lib.assertOneOf "romID" romID roms;
> +  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```

fix whitespace to make nixfmt happy
Also maybe use finalAttrs?
