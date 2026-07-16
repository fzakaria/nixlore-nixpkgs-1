From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Thu, 16 Jul 2026 21:12:16 +0000
Message-ID: <378389.rc3598955986@nixpkgs.nixlore.dev>
In-Reply-To: <378389.patch.62e477981263@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.patch.62e477981263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r3598955986
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  pname = "logica";
> +  # Build from main, as the last official release
> +  # 1.3.1415926535897 is 10 months and 146 commits behind
> +  version = "1.3.1415926535897-unstable-2026-05-16";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```
Already the default when using `buildPythonPackage`.
