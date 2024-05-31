From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] temurin-bin: init at 22, update sources
Date: Fri, 31 May 2024 09:25:02 +0000
Message-ID: <314377.rc1622049757@nixpkgs.nixlore.dev>
In-Reply-To: <314377.rc1615263048@nixpkgs.nixlore.dev>
References: <314377@nixpkgs.nixlore.dev> <314377.rc1615263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314377#discussion_r1622049757
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -227,7 +227,7 @@ in {
>        ../development/compilers/openjdk/22.nix
>        ../development/compilers/zulu/22.nix
>        {
> -        openjdk22-bootstrap = temurin-bin.jdk-21;
> +        openjdk22-bootstrap = temurin-bin.jdk-22;

I hadn't considered the dependency on an EOL JDK. That's a good point.

 By cyclic dependency, I mean that Temurin depends on the same OpenJDK source code that the derivation does.
