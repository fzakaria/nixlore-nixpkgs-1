From: "OluchiTheAnalyst" <OluchiTheAnalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: 0-unstable-2024-09-23 -> 0-unstable-2024-12-12
Date: Fri, 04 Apr 2025 07:36:52 +0000
Message-ID: <395804.rc2028281472@nixpkgs.nixlore.dev>
In-Reply-To: <395804.rc2028247876@nixpkgs.nixlore.dev>
References: <395804@nixpkgs.nixlore.dev> <395804.rc2028247876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395804#discussion_r2028281472
X-GitHub-Login: OluchiTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -52,7 +53,12 @@ mkYarnPackage rec {
> [...]
>      platforms = lib.platforms.all;
> -    maintainers = with lib.maintainers; [ shogo ];
> +    maintainers =
> +      with lib.maintainers;
> +      [
> +        shogo
> +      ]
> +      ++ lib.teams.ngi.members;

@eljamm I have made these correction. but some checks are still failing. 
please could you have a look?
