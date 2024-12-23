From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Mon, 23 Dec 2024 08:07:33 +0000
Message-ID: <367042.rc1895387900@nixpkgs.nixlore.dev>
In-Reply-To: <367042.rc1895048510@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.rc1895048510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1895387900
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  perl,
> +}:
> +
> +let
> +  pname = "managarr";
> +  version = "0.4.2";
> +in
> +

I can do that, it's not useless though as the version is used twice, and the attribute set isn't recursive (as I thought recursive sets were to be avoided as a general rule of thumb).

Edit: Have changed it to a recursive set
