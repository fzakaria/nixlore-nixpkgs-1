From: "Sicheng-Pan" <Sicheng-Pan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Wed, 21 Aug 2024 18:23:43 +0000
Message-ID: <334984.rc1725529786@nixpkgs.nixlore.dev>
In-Reply-To: <334984.rc1719856497@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev> <334984.rc1719856497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#discussion_r1725529786
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [ ./nix-plugin.patch ];
> +
> +  extraBuildInputs = [
> +    extra-cmake-modules
> +    full

This should have been resolved with the discussion below.
