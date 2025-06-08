From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] upsies: init at 2025.04.21
Date: Sun, 08 Jun 2025 23:09:52 +0000
Message-ID: <407500.rc2134851195@nixpkgs.nixlore.dev>
In-Reply-To: <407500.patch.057f4d3c3f83@nixpkgs.nixlore.dev>
References: <407500@nixpkgs.nixlore.dev> <407500.patch.057f4d3c3f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407500#discussion_r2134851195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyimgbox/default.nix b/pkgs/development/python-modules/pyimgbox/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  version = "1.0.7";
> +  pyproject = true;
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "plotski";
> +    repo = "pyimgbox";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
