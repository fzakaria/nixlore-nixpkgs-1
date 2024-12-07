From: "sernl" <sernl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yao-pkg: init at 6.1.1
Date: Sat, 07 Dec 2024 09:26:45 +0000
Message-ID: <362297.rc1874384350@nixpkgs.nixlore.dev>
In-Reply-To: <362297.rc1874054365@nixpkgs.nixlore.dev>
References: <362297@nixpkgs.nixlore.dev> <362297.rc1874054365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362297#discussion_r1874384350
X-GitHub-Login: sernl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yao-pkg/package.nix b/pkgs/by-name/ya/yao-pkg/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    "--frozen-lockfile"
> +    "--ignore-platform"
> +    "--ignore-scripts"
> +    "--no-progress"
> +    "--offline"
> +    "--prefer-offline"
> +    "--production"
> +    "--yarn-offline-mirror"

I'm not sure tbh. I've looked at the docs and couldn't find much information on this and have looked at other submissions. I added these at the time just to be "extra safe" seeing this was my first nixpkg submission, although without them they also work? I've left them in but open to what you have to say about them if you think it needs to be removed
