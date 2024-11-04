From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localsend: 1.15.4-unstable-2024-10-26 -> 1.16.1
Date: Mon, 04 Nov 2024 14:43:48 +0000
Message-ID: <353481.rc1827849524@nixpkgs.nixlore.dev>
In-Reply-To: <353481.patch.606ea3756ea7@nixpkgs.nixlore.dev>
References: <353481@nixpkgs.nixlore.dev> <353481.patch.606ea3756ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353481#discussion_r1827849524
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
> @@ -11,27 +11,68 @@
> [...]
> +      hash = "sha256-0FBHT7hIDVpRVc+a1Y7g35MGzoE66oGf0CvsU1dUqCc=";
>      };
>  
>      sourceRoot = "${src.name}/app";
>  
>      pubspecLock = lib.importJSON ./pubspec.lock.json;
>  
> +    customSourceBuilders = {

Please put this in https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/dart/package-source-builders, same for hiddify...
