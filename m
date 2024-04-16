From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.2.6 -> 0.3.0
Date: Tue, 16 Apr 2024 13:39:39 +0000
Message-ID: <304545.rc1567382677@nixpkgs.nixlore.dev>
In-Reply-To: <304545.patch.a3dddfc24454@nixpkgs.nixlore.dev>
References: <304545@nixpkgs.nixlore.dev> <304545.patch.a3dddfc24454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304545#discussion_r1567382677
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -21,16 +21,17 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "riverwm";
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "river";
>      repo = "river";
> -    rev = "refs/tags/v${finalAttrs.version}";

Does the Gitea fetcher not support this ref format?
