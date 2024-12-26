From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv-migrate: use tag in src, do not use src in other places
Date: Thu, 26 Dec 2024 03:37:06 +0000
Message-ID: <368244.rc1897595111@nixpkgs.nixlore.dev>
In-Reply-To: <368244.patch.26ec4029576e@nixpkgs.nixlore.dev>
References: <368244@nixpkgs.nixlore.dev> <368244.patch.26ec4029576e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368244#discussion_r1897595111
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pv-migrate/package.nix b/pkgs/by-name/pv/pv-migrate/package.nix
> @@ -3,6 +3,7 @@
>    buildGoModule,
>    fetchFromGitHub,
>    installShellFiles,
> +  gitUpdater,

this isn't needed -- nix-update will work fine for updating github releases
https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq
