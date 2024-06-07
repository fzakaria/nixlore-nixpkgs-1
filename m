From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Fri, 07 Jun 2024 20:13:14 +0000
Message-ID: <306616.rc1631646427@nixpkgs.nixlore.dev>
In-Reply-To: <306616.rc1627615873@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev> <306616.rc1627615873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1631646427
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/22.nix b/pkgs/development/compilers/openjdk/22.nix
> @@ -144,9 +148,7 @@ let
>      # https://openjdk.org/groups/build/doc/building.html
>      configureFlags = [
>        "--with-boot-jdk=${openjdk-bootstrap.home}"
> -      "--with-version-build=${version.build}"
> -      "--with-version-opt=nixos"
> -      "--with-version-pre="

It feels like it displays a little bit weirdly, with `(nix)` before the version, etc. But that's less of our problem and more of OpenJDK's problem. Looks good to me!
