From: "geodic" <geodic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 03:18:59 +0000
Message-ID: <368048.rc1897070635@nixpkgs.nixlore.dev>
In-Reply-To: <368048.rc1897063354@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.rc1897063354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897070635
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +
> +    src = fetchFromGitHub {
> +      owner = "Eugeny";
> +      repo = "tabby";
> +      rev = "v${version}";
> +      hash = "sha256-l3Hyt3e1edJjb7vL66JDllkpHwTU5efsNbgJ5Pcvn60=";
> +      leaveDotGit = true;
> +      deepClone = true;

I think it is required by electron-rebuild. I tried to patch it, but it looks like it isn't an easy job. I will try to figure something out though...
