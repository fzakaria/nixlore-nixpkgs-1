From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.topojson: init at 1.9; rdp,python312Package.simplification: init
Date: Tue, 18 Mar 2025 16:50:56 +0000
Message-ID: <329928.rc2001510930@nixpkgs.nixlore.dev>
In-Reply-To: <329928.patch.a9ac3a0eb5d3@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev> <329928.patch.a9ac3a0eb5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928#discussion_r2001510930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/topojson/default.nix b/pkgs/development/python-modules/topojson/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "topojson";
> +  version = "1.9";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mattijn";
> +    repo = "topojson";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
