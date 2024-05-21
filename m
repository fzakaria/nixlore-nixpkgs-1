From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raylib-python-cffi: init at 5.0.0.2, physac: init at 2.5-unstable-2024-05-21, raygui: init at 4.0-unstable-2024-05-21
Date: Tue, 21 May 2024 06:03:23 +0000
Message-ID: <313278.rc1607690303@nixpkgs.nixlore.dev>
In-Reply-To: <313278.patch.7d0aaba0cddc@nixpkgs.nixlore.dev>
References: <313278@nixpkgs.nixlore.dev> <313278.patch.7d0aaba0cddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313278#discussion_r1607690303
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    repo = "raylib-python-cffi";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-DlnZRJZ0ZnkLii09grA/lGsJHPUYrbaJ55BVWJ8JzfM=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    cffi

`cffi` should go to `dependencies`.
https://github.com/electronstudio/raylib-python-cffi/blob/1232b700a530b2bc7080a4177714aebd9b72a419/setup.py#L41
