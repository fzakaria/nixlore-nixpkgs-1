From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.doubles: init at 1.5.3
Date: Wed, 20 Aug 2025 13:36:42 +0000
Message-ID: <357592.rc2288199711@nixpkgs.nixlore.dev>
In-Reply-To: <357592.patch.de09dd216dd3@nixpkgs.nixlore.dev>
References: <357592@nixpkgs.nixlore.dev> <357592.patch.de09dd216dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357592#discussion_r2288199711
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doubles/default.nix b/pkgs/development/python-modules/doubles/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "doubles";
> +  version = "1.5.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "uber";
> +    repo = "doubles";
> +    rev = "v" + version;

Should be `tag = "v${version}";`.
