From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Tue, 12 Mar 2024 17:53:59 +0000
Message-ID: <286267.rc1521900936@nixpkgs.nixlore.dev>
In-Reply-To: <286267.rc1521385716@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev> <286267.rc1521385716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#discussion_r1521900936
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

I'll bump the version when I get back to my computer. I'll also mark it as not a draft too.
