From: "thtrf" <thtrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addwater: init at 1.1.6
Date: Wed, 23 Oct 2024 11:32:25 +0000
Message-ID: <350254.rc1812536968@nixpkgs.nixlore.dev>
In-Reply-To: <350254.rc1812188387@nixpkgs.nixlore.dev>
References: <350254@nixpkgs.nixlore.dev> <350254.rc1812188387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350254#discussion_r1812536968
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/addwater/package.nix b/pkgs/by-name/ad/addwater/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    blueprint-compiler
> +    desktop-file-utils
> +    meson
> +    ninja
> +    wrapGAppsHook4
> +    appstream

Yes, but I found out that the settings don't start because they use AdwButtonRow. However, AdwButtonRow is only available from libadwaita version 1.6.
