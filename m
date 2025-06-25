From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.google-adk: init at 1.4.2
Date: Wed, 25 Jun 2025 06:46:38 +0000
Message-ID: <419611.rc2165928058@nixpkgs.nixlore.dev>
In-Reply-To: <419611.patch.042b54c1d891@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev> <419611.patch.042b54c1d891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611#discussion_r2165928058
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-adk/default.nix b/pkgs/development/python-modules/google-adk/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRelaxDeps = [
> +    # project.toml lists requests 2.32.4 as required.

You can pin it, if you need to
