From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] temurin-bin: init at 22, update sources
Date: Sun, 26 May 2024 16:44:14 +0000
Message-ID: <314377.rc1615263048@nixpkgs.nixlore.dev>
In-Reply-To: <314377.patch.64073966b4a9@nixpkgs.nixlore.dev>
References: <314377@nixpkgs.nixlore.dev> <314377.patch.64073966b4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314377#discussion_r1615263048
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

Not a big deal, but I think we should keep the version at 21 here, to align with the recommended version in the [OpenJDK build documentation](https://openjdk.org/groups/build/doc/building.html#boot-jdk-requirements):
> ... the boot JDK for building JDK major version N should be a JDK of major version N-1
