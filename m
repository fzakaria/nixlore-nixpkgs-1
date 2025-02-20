From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lida: init at 0.0.14
Date: Thu, 20 Feb 2025 20:57:15 +0000
Message-ID: <383724.rc1964327563@nixpkgs.nixlore.dev>
In-Reply-To: <383724.patch.c2bcbbd44fc3@nixpkgs.nixlore.dev>
References: <383724@nixpkgs.nixlore.dev> <383724.patch.c2bcbbd44fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383724#discussion_r1964327563
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lida/default.nix b/pkgs/development/python-modules/lida/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    web = [
> +      fastapi
> +      uvicorn
> +    ];
> +  };
> +
> +  # require network
> +  doCheck = false;

any way to just disable a specific test or do they all require networking?
