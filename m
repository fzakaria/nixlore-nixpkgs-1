From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Tue, 12 Mar 2024 16:29:37 +0000
Message-ID: <286267.rc1521783015@nixpkgs.nixlore.dev>
In-Reply-To: <286267.rc1521385716@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev> <286267.rc1521385716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#discussion_r1521783015
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/21.nix b/pkgs/development/compilers/openjdk/21.nix
> @@ -14,8 +14,8 @@
>  let
>    version = {
>      feature = "21";
> -    interim = "";
> -    build = "35";
> +    interim = ".0.3";
> +    build = "1";

Yeah I've... always hated how the versions are stored for the Java packages. I'm intending on trying to redo the Java packages entirely so they can share more infrastructure, but that is a project for a separate PR. I'll make this edit for version 21 when I get the chance.
