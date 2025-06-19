From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tombi: init at 0.4.9
Date: Thu, 19 Jun 2025 08:16:46 +0000
Message-ID: <418057.rc2156426332@nixpkgs.nixlore.dev>
In-Reply-To: <418057.patch.407ff82478b2@nixpkgs.nixlore.dev>
References: <418057@nixpkgs.nixlore.dev> <418057.patch.407ff82478b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418057#discussion_r2156426332
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tombi-toml";
> +    repo = "tombi";
> +    rev = "v${version}";
> +    sha256 = "sha256-2516aT6zaI5bntjjJ/p/yk0gWW6fzixQx5ESs29aS6Q=";
> +  };
> +
> +  # Tests relies on the presence of network

All tests?
