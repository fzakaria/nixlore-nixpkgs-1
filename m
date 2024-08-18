From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: 2.8.2 -> 2.26.0
Date: Sun, 18 Aug 2024 17:59:13 +0000
Message-ID: <335627.rc1721030330@nixpkgs.nixlore.dev>
In-Reply-To: <335627.patch.29014765300b@nixpkgs.nixlore.dev>
References: <335627@nixpkgs.nixlore.dev> <335627.patch.29014765300b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335627#discussion_r1721030330
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -79,6 +96,6 @@ buildPythonApplication rec {
>      maintainers = [ ];
>      homepage = "https://github.com/gaphor/gaphor";
>      license = licenses.asl20;
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];

```suggestion
    platforms = lib.platforms.linux;
```
