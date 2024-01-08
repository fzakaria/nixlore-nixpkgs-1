From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkpointBuildTools: mkCheckpointedBuild -> mkCheckpointBuild
Date: Mon, 08 Jan 2024 17:27:18 +0000
Message-ID: <279487.rc1445047052@nixpkgs.nixlore.dev>
In-Reply-To: <279487.patch.d7253bea6d73@nixpkgs.nixlore.dev>
References: <279487@nixpkgs.nixlore.dev> <279487.patch.d7253bea6d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279487#discussion_r1445047052
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
> @@ -2,35 +2,35 @@
> [...]
> +  - use `mkCheckpointBuild changedVBox checkpointArtifacts`
>    - enjoy shorter build times
> 
>  ## Example {#sec-checkpoint-build-example}
>  ```nix
> -{ pkgs ? import <nixpkgs> {} }: with (pkgs) checkpointBuildTools;
> +{ pkgs ? import <nixpkgs> {} }:
> +with (pkgs) checkpointBuildTools;

This doesn't seem like valid syntax :thinking:
