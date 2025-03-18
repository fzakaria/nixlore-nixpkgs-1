From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.topojson: init at 1.9; rdp,python312Package.simplification: init
Date: Tue, 18 Mar 2025 16:50:41 +0000
Message-ID: <329928.rc2001510566@nixpkgs.nixlore.dev>
In-Reply-To: <329928.patch.74c69266e466@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev> <329928.patch.74c69266e466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928#discussion_r2001510566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplification/default.nix b/pkgs/development/python-modules/simplification/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "simplification";
> +  version = "0.7.12";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "urschrei";
> +    repo = "simplification";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
