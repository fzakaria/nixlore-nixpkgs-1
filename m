From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manticoresearch: 6.2.12 -> 6.3.6
Date: Wed, 02 Oct 2024 10:20:55 +0000
Message-ID: <345904.rc1784265463@nixpkgs.nixlore.dev>
In-Reply-To: <345904.patch.108dda96567d@nixpkgs.nixlore.dev>
References: <345904@nixpkgs.nixlore.dev> <345904.patch.108dda96567d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345904#discussion_r1784265463
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/package.nix b/pkgs/by-name/ma/manticoresearch/package.nix
> @@ -51,16 +51,57 @@ let
>        platforms = lib.platforms.all;
>      };
>    });
> +
> +  cctz = stdenv.mkDerivation {
> +    pname = "manticore-cctz";
> +    version = "unstable-2024-05-08";

```suggestion
    version = "0-unstable-2024-05-08";
```
