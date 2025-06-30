From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aclpubcheck: init at 0.1-unstable-2026-09-11
Date: Mon, 30 Jun 2025 18:45:25 +0000
Message-ID: <421305.rc2175681299@nixpkgs.nixlore.dev>
In-Reply-To: <421305.patch.06f793578812@nixpkgs.nixlore.dev>
References: <421305@nixpkgs.nixlore.dev> <421305.patch.06f793578812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421305#discussion_r2175681299
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/aclpubcheck/package.nix b/pkgs/by-name/ac/aclpubcheck/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fetchFromGitHub,
> +  callPackage,
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "aclpubcheck";
> +  version = "0.2.0-unstable-2025-05-16";
> +  pyproject = true;

```suggestion
```
No it's not? There's no `pyproject.toml` at its root
