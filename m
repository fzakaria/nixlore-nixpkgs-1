From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jinja2-git-dir: init at 0.5.0
Date: Mon, 09 Mar 2026 22:15:36 +0000
Message-ID: <406748.rc2908217217@nixpkgs.nixlore.dev>
In-Reply-To: <406748.patch.cf80a2030657@nixpkgs.nixlore.dev>
References: <406748@nixpkgs.nixlore.dev> <406748.patch.cf80a2030657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406748#discussion_r2908217217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-git-dir/default.nix b/pkgs/development/python-modules/jinja2-git-dir/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "jinja2-git-dir";
> +  version = "0.5.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +

```suggestion
```
those are not supported right now
