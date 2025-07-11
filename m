From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 11 Jul 2025 16:16:24 +0000
Message-ID: <418507.rc2201166782@nixpkgs.nixlore.dev>
In-Reply-To: <418507.patch.009e813a4811@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.patch.009e813a4811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2201166782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ValvePython";
> +    repo = "steam";
> +    rev = "v${version}";
> +    hash = "sha256-OY04GsX3KMPvpsQl8sUurzFyJu+JKpES8B0iD6Z5uyw=";
> +  };
> +

```suggestion

  build-system = [ setuptools ];

```
