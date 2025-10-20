From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesta-viewer: init at 3.5.8
Date: Mon, 20 Oct 2025 14:01:49 +0000
Message-ID: <389345.rc2445117380@nixpkgs.nixlore.dev>
In-Reply-To: <389345.patch.3e1f6d207f76@nixpkgs.nixlore.dev>
References: <389345@nixpkgs.nixlore.dev> <389345.patch.3e1f6d207f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389345#discussion_r2445117380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesta-viewer/package.nix b/pkgs/by-name/ve/vesta-viewer/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    ];
> +    buildInputs = [
> +      glib
> +      libGL
> +      libGLU
> +      libgcc
> +      gtk3
> +      gtk2

Do we really need gtk2?
