From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] salt-lint: add 0.9.2
Date: Wed, 17 Jul 2024 21:04:51 +0000
Message-ID: <313854.rc1681739232@nixpkgs.nixlore.dev>
In-Reply-To: <313854.patch.9b86424f3174@nixpkgs.nixlore.dev>
References: <313854@nixpkgs.nixlore.dev> <313854.patch.9b86424f3174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313854#discussion_r1681739232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salt-lint/package.nix b/pkgs/by-name/sa/salt-lint/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  fetchPypi,
> +  python3Packages,
> +  testers,
> +  salt-lint,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "salt-lint";
> +  version = "0.9.2";

```suggestion
  version = "0.9.2";
  pyproject = true;
```
