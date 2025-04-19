From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just-formatter: init at 1.1.0
Date: Sat, 19 Apr 2025 12:19:14 +0000
Message-ID: <400011.rc2051465019@nixpkgs.nixlore.dev>
In-Reply-To: <400011.patch.d5edf193f545@nixpkgs.nixlore.dev>
References: <400011@nixpkgs.nixlore.dev> <400011.patch.d5edf193f545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400011#discussion_r2051465019
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/just-formatter/package.nix b/pkgs/by-name/ju/just-formatter/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-pJVvA2uzZzU5Rvh20gosYeasgCB6GAUjaWwqGWvLqAc=";
> +
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://github.com/eli-yip/just-formatter";
> +    description = "Format justfile from stdin to stdout.";

```suggestion
    description = "Format justfile from stdin to stdout";
```
