From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fichub-cli: init at 0.10.3
Date: Wed, 17 Jul 2024 17:05:11 +0000
Message-ID: <325173.rc1681397856@nixpkgs.nixlore.dev>
In-Reply-To: <325173.patch.aca2ed897385@nixpkgs.nixlore.dev>
References: <325173@nixpkgs.nixlore.dev> <325173.patch.aca2ed897385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325173#discussion_r1681397856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fichub-cli/package.nix b/pkgs/by-name/fi/fichub-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "fichub-cli";
> +  version = "0.10.2";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    # Before version 0.10.0, we could `inherit pname` because the PyPI files were under the URL with dashes
> +    # From version 0.10.0 onward, the files are only accessible via the URL with underscores

```suggestion
```
that happens for many many packages and no one will question it.
