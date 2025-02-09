From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 1.8.6 -> 1.9.0
Date: Sun, 09 Feb 2025 22:46:35 +0000
Message-ID: <379858.rc1948258470@nixpkgs.nixlore.dev>
In-Reply-To: <379858.patch.4dc9c3973f49@nixpkgs.nixlore.dev>
References: <379858@nixpkgs.nixlore.dev> <379858.patch.4dc9c3973f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379858#discussion_r1948258470
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -1,28 +1,27 @@
> [...]
> +  unpackPhase = ''
> +    7z x $src
> +    bsdtar -xf Payload~
> +  '';
> +
> +  dontBuild = true;
>  
>    installPhase = ''

add `runHook {pre,post}Install`?
