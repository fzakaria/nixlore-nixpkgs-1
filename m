From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2025-06-18 -> 0-unstable-2025-06-27
Date: Tue, 01 Jul 2025 10:06:48 +0000
Message-ID: <420704.rc2177097623@nixpkgs.nixlore.dev>
In-Reply-To: <420704.rc2177082084@nixpkgs.nixlore.dev>
References: <420704@nixpkgs.nixlore.dev> <420704.rc2177082084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420704#discussion_r2177097623
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -35,17 +35,17 @@
>  
>  let
>    # Note: The cacert version is synthetic and must match the version in the package's CMake
> -  cacert_version = "2023-12-12";
> +  cacert_version = "2025-05-20";

Yeah, how does firefox and chromium read the license? I think at least we should try to use the one from Nixpkgs to aid unified management of security issues
