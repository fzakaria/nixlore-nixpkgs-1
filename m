From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysmenu: init at unstable-2024-06-13
Date: Wed, 19 Jun 2024 13:54:37 +0000
Message-ID: <320387.rc1646253732@nixpkgs.nixlore.dev>
In-Reply-To: <320387.rc1645839485@nixpkgs.nixlore.dev>
References: <320387@nixpkgs.nixlore.dev> <320387.rc1645839485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320387#discussion_r1646253732
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysmenu/package.nix b/pkgs/by-name/sy/sysmenu/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  gtkmm4,
> +  gtk4-layer-shell,
> +  wrapGAppsHook4,
> +  unstableGitUpdater,
> +}:
> +stdenv.mkDerivation {
> +  pname = "sysmenu";
> +  version = "unstable-13-06-2024";

@Aleksanaa I'm using that formatting as far as I am aware?

![image](https://github.com/NixOS/nixpkgs/assets/3139724/8afc2e11-2c17-4433-8f8a-a30f4f9fcb27)
