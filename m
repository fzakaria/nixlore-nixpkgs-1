From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] JDK updates and removals
Date: Thu, 26 Sep 2024 13:52:36 +0000
Message-ID: <344544.rc1777125260@nixpkgs.nixlore.dev>
In-Reply-To: <344544.patch.64e24d184d3b@nixpkgs.nixlore.dev>
References: <344544@nixpkgs.nixlore.dev> <344544.patch.64e24d184d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344544#discussion_r1777125260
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

Can you just confirm that the reported version is correct without setting this?
