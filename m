From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-browser: init at 1.38.0-48670
Date: Tue, 16 Apr 2024 09:37:53 +0000
Message-ID: <304337.rc1567058429@nixpkgs.nixlore.dev>
In-Reply-To: <304337.rc1566962163@nixpkgs.nixlore.dev>
References: <304337@nixpkgs.nixlore.dev> <304337.rc1566962163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304337#discussion_r1567058429
X-GitHub-Login: 4evy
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

I'm little bit confused... Are you asking me to remove lines 19-21?
