From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-run: remove from nodePackages
Date: Wed, 26 Jun 2024 16:09:52 +0000
Message-ID: <322574.rc1655153872@nixpkgs.nixlore.dev>
In-Reply-To: <322574.rc1654538934@nixpkgs.nixlore.dev>
References: <322574@nixpkgs.nixlore.dev> <322574.rc1654538934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322574#discussion_r1655153872
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-run/package.nix b/pkgs/by-name/gi/git-run/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-PdxKFopmuNRWkSwPDX1wcNTvRtbVScl1WsZi7sdkKMw=";
> +
> +  makeCacheWritable = true;
> +  buildPhase = ''
> +    true
> +  '';

Yes it did, thanks!
