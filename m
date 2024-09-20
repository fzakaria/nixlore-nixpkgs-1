From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] way-shell: init package and module
Date: Fri, 20 Sep 2024 10:48:12 +0000
Message-ID: <343051.rc1768395302@nixpkgs.nixlore.dev>
In-Reply-To: <343051.patch.0959e3a970ea@nixpkgs.nixlore.dev>
References: <343051@nixpkgs.nixlore.dev> <343051.patch.0959e3a970ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343051#discussion_r1768395302
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/way-shell/package.nix b/pkgs/by-name/wa/way-shell/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  strictDeps = true;
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [
> +    glib
> +    pkg-config
> +    wrapGAppsHook4

ofborg said you are missing `wayland-scanner`
