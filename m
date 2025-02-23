From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Sun, 23 Feb 2025 19:41:35 +0000
Message-ID: <384329.rc1966866008@nixpkgs.nixlore.dev>
In-Reply-To: <384329.patch.612dfe65a789@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.patch.612dfe65a789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1966866008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "miurahr";
> +    repo = "pyppmd";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
