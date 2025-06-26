From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitsnpicas: init at 2.1
Date: Thu, 26 Jun 2025 11:26:14 +0000
Message-ID: <409810.rc2168840184@nixpkgs.nixlore.dev>
In-Reply-To: <409810.rc2168821777@nixpkgs.nixlore.dev>
References: <409810@nixpkgs.nixlore.dev> <409810.rc2168821777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409810#discussion_r2168840184
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitsnpicas/package.nix b/pkgs/by-name/bi/bitsnpicas/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    homepage = "https://github.com/kreativekorp/bitsnpicas";
> +    # Written in https://github.com/kreativekorp/bitsnpicas/blob/v2.1/main/java/BitsNPicas/LICENSE
> +    license = lib.licenses.mpl11;
> +    mainProgram = "bitsnpicas";
> +    maintainers = with lib.maintainers; [
> +      kachick
> +    ];
> +    inherit (jdk.meta) platforms;

https://github.com/NixOS/nixpkgs/compare/4aec084057cc1f9f7da16f9ed809dafe7a8fc1d8..29ed443f2cf1a130ab60e4b249fa5d7cbd3158c6

```console
> nix eval .#bitsnpicas.meta.platforms
[ "i686-linux" "x86_64-linux" "aarch64-linux" "armv7l-linux" "armv6l-linux" "powerpc64le-linux" "riscv64-linux" "aarch64-darwin" "x86_64-darwin" "i686-cygwin" "x86_64-cygwin" "aarch64-windows" "x86_64-windows" "i686-windows" ]
```
