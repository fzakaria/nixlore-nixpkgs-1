From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2023 -> 2024
Date: Sat, 06 Jul 2024 17:20:50 +0000
Message-ID: <314295.rc1667396184@nixpkgs.nixlore.dev>
In-Reply-To: <314295.patch.ed0f599b4fd0@nixpkgs.nixlore.dev>
References: <314295@nixpkgs.nixlore.dev> <314295.patch.ed0f599b4fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314295#discussion_r1667396184
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -220,7 +219,7 @@ in stdenv.mkDerivation (finalAttrs: rec {
>      ];
>      license = licenses.bsd3;
>      maintainers = [ maintainers.jwiegley maintainers.jvanbruegge ];
> -    platforms = platforms.unix;
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.unix;
    broken = stdenv.isDarwin;
```
