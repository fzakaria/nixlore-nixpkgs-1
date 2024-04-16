From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-browser: init at 1.38.0-48670
Date: Tue, 16 Apr 2024 08:32:59 +0000
Message-ID: <304337.rc1566962163@nixpkgs.nixlore.dev>
In-Reply-To: <304337.patch.aa1be691604e@nixpkgs.nixlore.dev>
References: <304337@nixpkgs.nixlore.dev> <304337.patch.aa1be691604e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304337#discussion_r1566962163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    url = "https://releases.arc.net/release/Arc-${finalAttrs.version}.dmg";
> +    hash = "sha256-6LJEIkr1NA8HHxbLWtd/OTlPPErh05UTjVhjuZVcmTg=";
> +  };
> +
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontFixup = true;

Probably the first three can be left enabled as they are noops.
