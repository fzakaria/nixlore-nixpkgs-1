From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joomla: init at 5.2.3
Date: Sat, 22 Feb 2025 23:39:16 +0000
Message-ID: <383176.rc1966625661@nixpkgs.nixlore.dev>
In-Reply-To: <383176.patch.e279a1e267a4@nixpkgs.nixlore.dev>
References: <383176@nixpkgs.nixlore.dev> <383176.patch.e279a1e267a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383176#discussion_r1966625661
X-GitHub-Login: ethancedwards8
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

runHook {pre,post}Install
