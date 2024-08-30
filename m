From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overturemaps: init at 0.9.0
Date: Fri, 30 Aug 2024 15:12:18 +0000
Message-ID: <338317.rc1738899726@nixpkgs.nixlore.dev>
In-Reply-To: <338317.rc1737896359@nixpkgs.nixlore.dev>
References: <338317@nixpkgs.nixlore.dev> <338317.rc1737896359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338317#discussion_r1738899726
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/overturemaps/default.nix b/pkgs/tools/misc/overturemaps/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "OvertureMaps";
> +    repo = "overturemaps-py";
> +    rev = "55a15da30ef8c63f48770a822bbbeab58b124f33";
> +    sha256 = "sha256-X3LBibmvh4dGrV4AVmiOZI4Vh+9/2WehA2DwNf+semk=";
> +  };

I read some advice somewhere to prefer the option that allows for the possibility of running tests, often included in a source repo and not in packaged releases. Happy to change this though.
