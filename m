From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.snappy: init at 3.2
Date: Sun, 25 May 2025 19:58:26 +0000
Message-ID: <409968.rc2106293355@nixpkgs.nixlore.dev>
In-Reply-To: <409968.patch.3d1cc9c9f028@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev> <409968.patch.3d1cc9c9f028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968#discussion_r2106293355
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "cypari";
> +  version = "2.5.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "3-manifolds";
> +    repo = "CyPari";
> +    rev = "${version}_as_released";

`tag = `
