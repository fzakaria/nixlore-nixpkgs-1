From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: adjust meta descriptions to avoid definite or indefinite articles
Date: Thu, 05 Jun 2025 00:03:33 +0000
Message-ID: <414083.rc2127649917@nixpkgs.nixlore.dev>
In-Reply-To: <414083.r2898436643@nixpkgs.nixlore.dev>
References: <414083@nixpkgs.nixlore.dev> <414083.r2898436643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414083#discussion_r2127649917
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ecs-cli/package.nix b/pkgs/by-name/am/amazon-ecs-cli/package.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ECS_CLI.html";
>      description = "Amazon ECS command line interface";
> -    longDescription = "The Amazon Elastic Container Service (Amazon ECS) command line interface (CLI) provides high-level commands to simplify creating, updating, and monitoring clusters and tasks from a local development environment.";
> +    longDescription = "Amazon Elastic Container Service (Amazon ECS) command line interface (CLI) provides high-level commands to simplify creating, updating, and monitoring clusters and tasks from a local development environment.";

```suggestion
    longDescription = "The Amazon Elastic Container Service (Amazon ECS) command line interface (CLI) provides high-level commands to simplify creating, updating, and monitoring clusters and tasks from a local development environment.";
```
I don't think we have rules about `longDescription`, especially since this one is a full sentence.
