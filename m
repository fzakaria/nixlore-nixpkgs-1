From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Wed, 22 May 2024 18:35:59 +0000
Message-ID: <286267.rc1610473780@nixpkgs.nixlore.dev>
In-Reply-To: <286267.rc1610455209@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev> <286267.rc1610455209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#discussion_r1610473780
X-GitHub-Login: Infinidoge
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

Hmm, good point. I'm not too in touch with the JetBrains IDEs ever since I dropped PyCharm ages ago, so I'm not an expert on that. I'll try it out to see if it works, but I'll probably change the PR to just bump to the latest 17 version.

A separate PR might be made to add a separate JBR 21 package, but that's something for later.
