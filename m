From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Fri, 07 Jun 2024 10:24:09 +0000
Message-ID: <306616.rc1630998479@nixpkgs.nixlore.dev>
In-Reply-To: <306616.rc1627615873@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev> <306616.rc1627615873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1630998479
X-GitHub-Login: jlesquembre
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

`"--with-vendor-version-string=(nix)"`:
```
openjdk 22-ga 2024-03-19
OpenJDK Runtime Environment (nix) (build 22-ga)
OpenJDK 64-Bit Server VM (nix) (build 22-ga, mixed mode, sharing)
```

@doronbehar makes sense, changing my vote to `(nix)`, I like it more :) 
Let's wait for @Infinidoge vote
