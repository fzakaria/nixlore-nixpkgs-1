From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Thu, 19 Sep 2024 11:57:16 +0000
Message-ID: <342933.rc1766700886@nixpkgs.nixlore.dev>
In-Reply-To: <342933.rc1766621870@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev> <342933.rc1766621870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#discussion_r1766700886
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "rime-ice";
> +    rev = "${finalAttrs.version}";
> +    hash = "sha256-lpPwGzuAAAzJBgcVW0o5z4lzAzKUOuo7Ae6ySltzhVE=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/rime-data
> +    cp -r ./* $out/share/rime-data

I am not sure which parts are necessary and which are unnecessary; I need to ask upstream first to accurately distinguish between them
