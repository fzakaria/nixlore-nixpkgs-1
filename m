From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-browser: init at 1.38.0-48670
Date: Wed, 17 Apr 2024 21:20:53 +0000
Message-ID: <304337.rc1569569381@nixpkgs.nixlore.dev>
In-Reply-To: <304337.rc1566962163@nixpkgs.nixlore.dev>
References: <304337@nixpkgs.nixlore.dev> <304337.rc1566962163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304337#discussion_r1569569381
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

Yes, if they don't interfere with the build, we should just keep the enabled.

Why don't we want to fixup here?
