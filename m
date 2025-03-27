From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretls: init at 3.8.1
Date: Thu, 27 Mar 2025 19:44:54 +0000
Message-ID: <393761.rc2017506633@nixpkgs.nixlore.dev>
In-Reply-To: <393761@nixpkgs.nixlore.dev>
References: <393761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393761#discussion_r2017506633
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17862,4 +17862,8 @@ with pkgs;
>    rustdesk-flutter = callPackage ../by-name/ru/rustdesk-flutter/package.nix {
>      flutter = flutter324;
>    };
> +
> +  libretls = callPackage ./../by-name/li/libretls/package.nix {
> +    openssl = openssl;
> +  };

This shouldn't be needed if you don't actually override anything

```suggestion
```
