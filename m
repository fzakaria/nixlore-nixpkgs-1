From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flclash: 0.8.68 -> 0.8.69
Date: Sun, 08 Dec 2024 11:34:11 +0000
Message-ID: <362624.rc1874769185@nixpkgs.nixlore.dev>
In-Reply-To: <362624.rc1874745099@nixpkgs.nixlore.dev>
References: <362624@nixpkgs.nixlore.dev> <362624.rc1874745099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362624#discussion_r1874769185
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
> @@ -42,18 +50,30 @@ let
> [...]
>      };
>    };
>  in
> -flutter.buildFlutterApplication {
> +flutter324.buildFlutterApplication {
>    inherit pname version src;
>  
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;

Yes, just indicate that is not a mistake
