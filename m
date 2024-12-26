From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv-migrate: use tag in src, do not use src in other places
Date: Thu, 26 Dec 2024 03:40:52 +0000
Message-ID: <368244.rc1897596659@nixpkgs.nixlore.dev>
In-Reply-To: <368244.rc1897595111@nixpkgs.nixlore.dev>
References: <368244@nixpkgs.nixlore.dev> <368244.rc1897595111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368244#discussion_r1897596659
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pv-migrate/package.nix b/pkgs/by-name/pv/pv-migrate/package.nix
> @@ -3,6 +3,7 @@
>    buildGoModule,
>    fetchFromGitHub,
>    installShellFiles,
> +  gitUpdater,

btw is there a central way to check what packages do not have auto updater capability yet?
