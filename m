From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvr-scan: init at 1.8.2
Date: Tue, 14 Apr 2026 13:06:08 +0000
Message-ID: <401564.rc3079644217@nixpkgs.nixlore.dev>
In-Reply-To: <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
References: <401564@nixpkgs.nixlore.dev> <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401564#discussion_r3079644217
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

```suggestion

  __structuredAttrs = true;

```
