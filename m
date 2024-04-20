From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cano: 0-unstable-2024-31-3 -> 0.1.0-alpha
Date: Sat, 20 Apr 2024 14:31:03 +0000
Message-ID: <301955.rc1573303111@nixpkgs.nixlore.dev>
In-Reply-To: <301955.patch.6a8e27add392@nixpkgs.nixlore.dev>
References: <301955@nixpkgs.nixlore.dev> <301955.patch.6a8e27add392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301955#discussion_r1573303111
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cano/package.nix b/pkgs/by-name/ca/cano/package.nix
> @@ -4,14 +4,14 @@
>  , gnumake
>  , ncurses
>  }:
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

Use `"v${finalAttrs.version}"`
