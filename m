From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: pin jdk version to jdk17
Date: Fri, 22 Mar 2024 16:37:41 +0000
Message-ID: <297556.rc1535869961@nixpkgs.nixlore.dev>
In-Reply-To: <297556.rc1535865286@nixpkgs.nixlore.dev>
References: <297556@nixpkgs.nixlore.dev> <297556.rc1535865286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297556#discussion_r1535869961
X-GitHub-Login: matt-snider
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

@wegank It would be better if you responded to the discussion about the general approach rather than this minor detail. 

By the way, hardcoding JDK 17 will break this package for users who are working on JDK 19. I believe generally we want to use the highest supported version.
