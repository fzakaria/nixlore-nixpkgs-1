From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.{idea,pycharm}-community-src: 2024.3.1.1 -> 2025.1.1.1, refactor
Date: Tue, 13 May 2025 11:55:18 +0000
Message-ID: <402057.rc2086641016@nixpkgs.nixlore.dev>
In-Reply-To: <402057.patch.729618a9b8db@nixpkgs.nixlore.dev>
References: <402057@nixpkgs.nixlore.dev> <402057.patch.729618a9b8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402057#discussion_r2086641016
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -30,16 +30,27 @@
> [...]
>    mvnDeps,
> +  repositories,
> +  kotlin-jps-plugin,
> +  kotlinc,
>  }:
>  
>  let
> -  kotlin_2_0_21 = kotlin.overrideAttrs (oldAttrs: {

Why are you upating kotlin? This is not mentioned in the PR description. Have you checked why we pinned this version before and made sure it's safe to do?
