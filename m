From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: pin jdk version to jdk17
Date: Fri, 22 Mar 2024 16:33:38 +0000
Message-ID: <297556.rc1535865286@nixpkgs.nixlore.dev>
In-Reply-To: <297556.patch.b15e15f73ed3@nixpkgs.nixlore.dev>
References: <297556@nixpkgs.nixlore.dev> <297556.patch.b15e15f73ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297556#discussion_r1535865286
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdt-language-server/package.nix b/pkgs/by-name/jd/jdt-language-server/package.nix
> @@ -2,11 +2,12 @@
>  , stdenv
>  , fetchurl
>  , python3
> -, jdk
> +, jdk17

How about overriding in `pkgs/top-level/all-packages.nix`?

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
