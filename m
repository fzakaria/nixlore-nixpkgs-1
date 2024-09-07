From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] so: fix build
Date: Sat, 07 Sep 2024 19:35:03 +0000
Message-ID: <340345.rc1748916560@nixpkgs.nixlore.dev>
In-Reply-To: <340345.patch.7dac292e9a2c@nixpkgs.nixlore.dev>
References: <340345@nixpkgs.nixlore.dev> <340345.patch.7dac292e9a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340345#discussion_r1748916560
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/so/package.nix b/pkgs/by-name/so/so/package.nix
> @@ -33,7 +33,10 @@ let
>        [ openssl ]
>        ++ lib.optionals stdenv.isDarwin [
>          libiconv
> +        CoreServices
>          Security
> +        SystemConfiguration
> +

```suggestion
```
