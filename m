From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Tue, 15 Jul 2025 21:31:39 +0000
Message-ID: <425530.rc2208743694@nixpkgs.nixlore.dev>
In-Reply-To: <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2208743694
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250715213139.OsuNeZiwOXPBi-9QnApcreuuaVtWpWU6J9kQJMSiEqk@z>

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  pythonImportsCheck = [ "dearpygui" ];
> +
> +  meta = {
> +    description = "fast and powerful Graphical User Interface Toolkit for Python with minimal dependencies";

This is ok
