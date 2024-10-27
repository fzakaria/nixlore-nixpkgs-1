From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: Add erlang_27 as runtime dependency
Date: Sun, 27 Oct 2024 15:43:33 +0000
Message-ID: <351458.rc1818127397@nixpkgs.nixlore.dev>
In-Reply-To: <351458.patch.8082648c80d9@nixpkgs.nixlore.dev>
References: <351458@nixpkgs.nixlore.dev> <351458.patch.8082648c80d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351458#discussion_r1818127397
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
> @@ -5,9 +5,11 @@
>  , git
>  , pkg-config
>  , openssl
> +, erlangVersion ? null
>  , Security
>  , nix-update-script
>  , SystemConfiguration
> +, pkgs

```suggestion
, erlang
, Security
, nix-update-script
, SystemConfiguration
```
