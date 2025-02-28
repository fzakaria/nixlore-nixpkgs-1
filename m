From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pglive: init at 0.8.2
Date: Fri, 28 Feb 2025 19:47:00 +0000
Message-ID: <383022.rc1975935755@nixpkgs.nixlore.dev>
In-Reply-To: <383022.patch.d07b582d44b7@nixpkgs.nixlore.dev>
References: <383022@nixpkgs.nixlore.dev> <383022.patch.d07b582d44b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383022#discussion_r1975935755
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pglive/default.nix b/pkgs/development/python-modules/pglive/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "pglive";
> +    tag = "v${version}";
> +    hash = "sha256-/z4hpWqxW4WkHa9SXfu7UXHoNrVpbqR7+YbsRQUuEA8=";
> +  };
> +
> +  # Add support for numpy >=2.x
> +  prePatch = ''
> +    substituteInPlace pyproject.toml \

does https://nixos.org/manual/nixpkgs/unstable/#using-pythonrelaxdepshook work here ?
