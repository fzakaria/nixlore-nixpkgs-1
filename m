From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] temurin-bin: init at 22, update sources
Date: Sun, 26 May 2024 17:11:50 +0000
Message-ID: <314377.rc1615267888@nixpkgs.nixlore.dev>
In-Reply-To: <314377.rc1615263048@nixpkgs.nixlore.dev>
References: <314377@nixpkgs.nixlore.dev> <314377.rc1615263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314377#discussion_r1615267888
X-GitHub-Login: Infinidoge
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

All recent versions of Java build with major version N, so this keeps it consistent.
