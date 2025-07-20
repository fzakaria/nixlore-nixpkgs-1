From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/top-level/stage.nix: add crossStdenv
Date: Sun, 20 Jul 2025 11:30:48 +0000
Message-ID: <410056.rc2217773219@nixpkgs.nixlore.dev>
In-Reply-To: <410056.patch.89697286a2c0@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev> <410056.patch.89697286a2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056#discussion_r2217773219
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cross-stdenv.nix b/pkgs/top-level/cross-stdenv.nix
> @@ -0,0 +1,519 @@
> [...]
> +
> +  libcs = [
> +    "musl"
> +    "glibc"
> +    "newlib"
> +    "newlib-nano"
> +    "msvcrt"
> +    "ucrt"

People *will* add stuff over time and it always confuses me. Where do I add this?

Might as well sort alphabetically instead of randomly:

```suggestion
    "glibc"
    "msvcrt"
    "musl"
    "newlib"
    "newlib-nano"
    "ucrt"
```
