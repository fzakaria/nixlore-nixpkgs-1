From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple-completion-language-server: init at 0-unstable-2025-01-31
Date: Sat, 01 Feb 2025 18:17:38 +0000
Message-ID: <378338.rc1938320715@nixpkgs.nixlore.dev>
In-Reply-To: <378338.patch.7660fca7e3c9@nixpkgs.nixlore.dev>
References: <378338@nixpkgs.nixlore.dev> <378338.patch.7660fca7e3c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378338#discussion_r1938320715
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple-completion-language-server/package.nix b/pkgs/by-name/si/simple-completion-language-server/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-L0Xa+B5hMkVKdOD0YAyGErbgAY68CHzzeP0CLew0BMs=";
> +
> +  buildFeatures = lib.optional withCitation [ "citation" ];
> +
> +  meta = {
> +    description = "Language server to enable word completion and snippets for Helix editor";

```suggestion
    description = "Language server to enable word completion and snippets for Helix editor";
    homepage = "https://github.com/estin/simple-completion-language-server";
```
