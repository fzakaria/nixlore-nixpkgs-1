From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv-migrate: use tag in src, do not use src in other places
Date: Thu, 26 Dec 2024 04:16:24 +0000
Message-ID: <368244.rc1897609528@nixpkgs.nixlore.dev>
In-Reply-To: <368244.rc1897595111@nixpkgs.nixlore.dev>
References: <368244@nixpkgs.nixlore.dev> <368244.rc1897595111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368244#discussion_r1897609528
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

I don't know. I usually look at the logs https://nixpkgs-update-logs.nix-community.org/ eg: https://nixpkgs-update-logs.nix-community.org/pv-migrate but It looks like it only logs when there is an update. if there is an update script I think it will log every time the script is run. but I don't think that helps find what you're looking for.
