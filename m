From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joomla: init at 5.2.3
Date: Thu, 27 Feb 2025 14:10:16 +0000
Message-ID: <383176.rc1973655366@nixpkgs.nixlore.dev>
In-Reply-To: <383176.rc1966625661@nixpkgs.nixlore.dev>
References: <383176@nixpkgs.nixlore.dev> <383176.rc1966625661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383176#discussion_r1973655366
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joomla/package.nix b/pkgs/by-name/jo/joomla/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  sourceRoot = ".";
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir $out
> +    cp -r * $out/
> +  '';

:sweat_smile: true! Added in the latest commit! Thanks!
