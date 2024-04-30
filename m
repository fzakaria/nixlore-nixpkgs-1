From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-gei: init at 1.7.1
Date: Tue, 30 Apr 2024 19:02:24 +0000
Message-ID: <283637.rc1585356443@nixpkgs.nixlore.dev>
In-Reply-To: <283637.patch.0cc66c26bc8d@nixpkgs.nixlore.dev>
References: <283637@nixpkgs.nixlore.dev> <283637.patch.0cc66c26bc8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283637#discussion_r1585356443
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-gei/package.nix b/pkgs/by-name/gh/gh-gei/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "github";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-F1sxT9wh/K6VP7n1SlmmvmHlcgxDJw6Rht2hPIiRFjE=";
> +  };
> +
> +  projectFile = "src/gei/gei.csproj";
> +  nugetDeps = ./deps.nix; # File generated with `nix-build -A package.passthru.fetch-deps`.

```suggestion
  nugetDeps = ./deps.nix; # File generated with `nix-build -A gh-gei.passthru.fetch-deps`.
```
