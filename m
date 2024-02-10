From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rose-pine-cursor: init at 1.1.0
Date: Sat, 10 Feb 2024 18:33:45 +0000
Message-ID: <287612.rc1485213493@nixpkgs.nixlore.dev>
In-Reply-To: <287612.rc1485213104@nixpkgs.nixlore.dev>
References: <287612@nixpkgs.nixlore.dev> <287612.rc1485213104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287612#discussion_r1485213493
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rose-pine-cursor/package.nix b/pkgs/by-name/ro/rose-pine-cursor/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      hash = "sha256-hanfwx9ooT1TbmcgCr63KVYwC1OIzTwjmxzi4Zjcrdg=";
> +    })
> +  ];
> +
> +  sourceRoot = ".";
> +
> +  dontConfigure = true;
> +  dontBuild = true;

I am aware, but it's unecessary if it's not used, but if you want me to remove it just confirm it
