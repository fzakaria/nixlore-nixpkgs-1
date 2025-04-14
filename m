From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cve-bin-tool: 3.3 -> 3.4
Date: Mon, 14 Apr 2025 20:56:43 +0000
Message-ID: <369188.rc2042915490@nixpkgs.nixlore.dev>
In-Reply-To: <369188.patch.aa7b2df78dd9@nixpkgs.nixlore.dev>
References: <369188@nixpkgs.nixlore.dev> <369188.patch.aa7b2df78dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369188#discussion_r2042915490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lib4vex/default.nix b/pkgs/development/python-modules/lib4vex/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    csaf-tool
> +    lib4sbom
> +    packageurl-python
> +  ];
> +

```suggestion

  # has no tests
  doCheck = false;

```
