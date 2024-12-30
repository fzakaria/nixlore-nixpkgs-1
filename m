From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.orange3: setup direct dependencies to fetch from GitHub + bump
Date: Mon, 30 Dec 2024 08:15:00 +0000
Message-ID: <354279.rc1899357615@nixpkgs.nixlore.dev>
In-Reply-To: <354279.patch.91ab55610b71@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev> <354279.patch.91ab55610b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279#discussion_r1899357615
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
> @@ -26,18 +27,19 @@
> [...]
> -  version = "0.2.2";
> +  version = "0.2.4";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "biolab";
>      repo = "orange-canvas-core";
>      rev = "refs/tags/${version}";

Use `tag`
