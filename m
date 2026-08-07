From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-top-level-workspace: init at 0-unstable-2024-11-22
Date: Fri, 07 Aug 2026 15:14:19 +0000
Message-ID: <411127.rc3736768276@nixpkgs.nixlore.dev>
In-Reply-To: <411127.patch.a6c759acae9f@nixpkgs.nixlore.dev>
References: <411127@nixpkgs.nixlore.dev> <411127.patch.a6c759acae9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411127#discussion_r3736768276
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-top-level-workspace/default.nix b/pkgs/development/python-modules/colcon-top-level-workspace/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  disabledTestPaths = [
> +    "test/test_flake8.py"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "colcon_top_level_workspace"
> +  ];
> +

Consider using `nix-update-script`.
