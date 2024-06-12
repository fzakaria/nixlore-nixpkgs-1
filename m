From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbump: init at 6.11.0
Date: Wed, 12 Jun 2024 18:57:21 +0000
Message-ID: <318548.rc1636946250@nixpkgs.nixlore.dev>
In-Reply-To: <318548.patch.1fc321ee73e3@nixpkgs.nixlore.dev>
References: <318548@nixpkgs.nixlore.dev> <318548.patch.1fc321ee73e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318548#discussion_r1636946250
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tb/tbump/package.nix b/pkgs/by-name/tb/tbump/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "tomlkit"
> +  ];
> +
> +  nativeBuildInputs = with python3Packages; [
> +    pythonRelaxDepsHook
> +  ];
> +
> +

extra empty line
