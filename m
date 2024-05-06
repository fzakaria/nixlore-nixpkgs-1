From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Mon, 06 May 2024 05:45:53 +0000
Message-ID: <270372.c2095235948@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2095235948
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could add multiple entries in `all-packages.nix` and [pass different arguments to `callPackage`](https://github.com/NixOS/nixpkgs/blob/66ae2791db3f7b457fa69b3b6f26064690e4af56/pkgs/top-level/all-packages.nix#L40039). [This](https://github.com/NixOS/nixpkgs/blob/66ae2791db3f7b457fa69b3b6f26064690e4af56/pkgs/by-name/README.md#changing-implicit-attribute-defaults) might be helpful as well.

Good point, done! There's now `nexus-mods-app` and `nexus-mods-app-unfree`, and only the latter has RAR support.
