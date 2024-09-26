From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud30: init at 30.0.0; nextcloud30Packages: init
Date: Thu, 26 Sep 2024 21:01:36 +0000
Message-ID: <342521.rc1777729388@nixpkgs.nixlore.dev>
In-Reply-To: <342521.patch.20ed9ccd88c0@nixpkgs.nixlore.dev>
References: <342521@nixpkgs.nixlore.dev> <342521.patch.20ed9ccd88c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342521#discussion_r1777729388
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -507,6 +507,12 @@
>  
>  - The kubelet configuration file can now be amended with arbitrary additional content using the `services.kubernetes.kubelet.extraConfig` option.
>  
> +- The latest available version of Nextcloud is v30 (available as `pkgs.nextcloud30`). The installation logic is as follows:
> +  - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**)
> +  - If [`system.stateVersion`](#opt-system.stateVersion) is >=24.05, `pkgs.nextcloud28` will be installed by default.

If we keep the stateVersion part, it's `nextcloud29` here.
