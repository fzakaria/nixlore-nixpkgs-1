From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] adds aarch64-darwin to jameica
Date: Sat, 26 Oct 2024 01:13:49 +0000
Message-ID: <351309.rc1817507269@nixpkgs.nixlore.dev>
In-Reply-To: <351309.r2397008825@nixpkgs.nixlore.dev>
References: <351309@nixpkgs.nixlore.dev> <351309.r2397008825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351309#discussion_r1817507269
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jameica/default.nix b/pkgs/applications/office/jameica/default.nix
> @@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
>        binaryBytecode # source bundles dependencies as jars
>      ];
>      license = licenses.gpl2Plus;
> -    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" ];
> +    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];

```suggestion
    platforms = platforms.unix;
```
