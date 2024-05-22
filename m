From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Wed, 22 May 2024 18:23:44 +0000
Message-ID: <286267.rc1610455209@nixpkgs.nixlore.dev>
In-Reply-To: <286267@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#discussion_r1610455209
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -37,16 +37,16 @@ let
> [...]
>  in
> -openjdk17.overrideAttrs (oldAttrs: rec {
> +openjdk21.overrideAttrs (oldAttrs: rec {
>    pname = "jetbrains-jdk" + lib.optionalString withJcef "-jcef";
> -  javaVersion = "17.0.8";
> -  build = "1000.8";
> +  javaVersion = "21.0.2";
> +  build = "375.1";

As far as I know, all of the current releases of JetBrains IDEs ship with JetBrains JDK version 17. Even though JetBrains publishes v21 builds of the runtime, using that with the IDEs right _may_ be asking for trouble.
