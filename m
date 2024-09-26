From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] JDK updates and removals
Date: Thu, 26 Sep 2024 15:26:01 +0000
Message-ID: <344544.rc1777314925@nixpkgs.nixlore.dev>
In-Reply-To: <344544.rc1777125260@nixpkgs.nixlore.dev>
References: <344544@nixpkgs.nixlore.dev> <344544.rc1777125260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344544#discussion_r1777314925
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/17.nix b/pkgs/development/compilers/openjdk/17.nix
> @@ -93,7 +93,7 @@ let
>  
>      configureFlags = [
>        "--with-boot-jdk=${openjdk-bootstrap.home}"
> -      "--with-version-build=${version.build}"
> +      #"--with-version-build=${version.build}"

> We could just use the +7 version rather than -ga since it’s the same tag, I guess. I don’t really know what’s best here.

I think I am more comfortable to switch to the non-ga versions, but I am fine for whatever you decide here.
