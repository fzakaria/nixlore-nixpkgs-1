From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.libbs: init at 2.8.0
Date: Sun, 16 Feb 2025 21:51:47 +0000
Message-ID: <369305.rc1957422633@nixpkgs.nixlore.dev>
In-Reply-To: <369305.patch.cea70513ef0d@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev> <369305.patch.cea70513ef0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305#discussion_r1957422633
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhidra/default.nix b/pkgs/development/python-modules/pyhidra/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ jpype1 ];
> +
> +  pythonImportsCheck = [ "pyhidra" ];
> +

add `passthru.updateScript = nix-update-script { };`
