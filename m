From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: init at 0.6.0
Date: Thu, 29 Feb 2024 13:34:50 +0000
Message-ID: <292333.rc1507593658@nixpkgs.nixlore.dev>
In-Reply-To: <292333.patch.10a27df4d64a@nixpkgs.nixlore.dev>
References: <292333@nixpkgs.nixlore.dev> <292333.patch.10a27df4d64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292333#discussion_r1507593658
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "lan-mouse";
> +    rev = "v${version}";
> +    hash = "sha256-98n0Y9oL/ll90NKHJC/25wkav9K+eVqrO7PlrJMoGmY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    glib # needed in both {b,nativeB}uildInptus
> +    pkg-config

I'd expect to see `wrapGAppsHook4` as well
