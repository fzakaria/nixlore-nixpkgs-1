From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: add {jre21, jre17, jre11}
Date: Fri, 04 Jul 2025 07:43:48 +0000
Message-ID: <422184.rc2184647335@nixpkgs.nixlore.dev>
In-Reply-To: <422184@nixpkgs.nixlore.dev>
References: <422184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422184#discussion_r2184647335
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
> @@ -45,5 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
>        This is a minimal JRE built from OpenJDK, containing only the specified modules.
>        It is suitable for running Java applications that do not require the full JDK.
>      '';
> +    mainProgram = "java";

This is not necessary, it's done in `jdk.meta` too :)
