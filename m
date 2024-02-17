From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdepend: 2.15.1 -> 2.16.2
Date: Sat, 17 Feb 2024 22:51:49 +0000
Message-ID: <289625.rc1493455769@nixpkgs.nixlore.dev>
In-Reply-To: <289625.rc1493441545@nixpkgs.nixlore.dev>
References: <289625@nixpkgs.nixlore.dev> <289625.rc1493441545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289625#discussion_r1493455769
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdepend/package.nix b/pkgs/by-name/pd/pdepend/package.nix
> @@ -24,6 +28,7 @@ php.buildComposerProject (finalAttrs: {
>        of your design in terms of extensibility, reusability and
>        maintainability.
>      ";
> +    mainProgram = "pdepend";
>      maintainers = lib.teams.php.members;
>      platforms = lib.platforms.all;

It's automatically added in the `buildComposerProject` wrapper.
