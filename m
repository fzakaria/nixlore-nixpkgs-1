From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cve-bin-tool: 3.3 -> 3.4
Date: Mon, 14 Apr 2025 20:56:08 +0000
Message-ID: <369188.rc2042914720@nixpkgs.nixlore.dev>
In-Reply-To: <369188.patch.32e1dc9b4562@nixpkgs.nixlore.dev>
References: <369188@nixpkgs.nixlore.dev> <369188.patch.32e1dc9b4562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369188#discussion_r2042914720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csaf-tool/default.nix b/pkgs/development/python-modules/csaf-tool/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    packageurl-python
> +    rich
> +  ];
> +

```suggestion

  # has no tests
  doCheck = false;

```
