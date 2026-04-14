From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvr-scan: init at 1.8.2
Date: Tue, 14 Apr 2026 13:07:04 +0000
Message-ID: <401564.rc3079649603@nixpkgs.nixlore.dev>
In-Reply-To: <401564.rc3079644217@nixpkgs.nixlore.dev>
References: <401564@nixpkgs.nixlore.dev> <401564.rc3079644217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401564#discussion_r3079649603
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvr-scan/package.nix b/pkgs/by-name/dv/dvr-scan/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  fetchFromGitHub,
> +  writableTmpDirAsHomeHook,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "dvr-scan";
> +  version = "1.8.2";
> +  pyproject = true;
> +

From logs
```
building '/nix/store/kkys2hba8ggkkqv1v25rqxiy193qp0fy-nixpkgs-vet.drv'...
- Attribute `pkgs.dvr-scan` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/by-name/dv/dvr-scan/package.nix.
 (NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
```
