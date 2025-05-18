From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: init at 0.22.1
Date: Sun, 18 May 2025 10:22:32 +0000
Message-ID: <316110.rc2094469386@nixpkgs.nixlore.dev>
In-Reply-To: <316110.patch.c649478ee981@nixpkgs.nixlore.dev>
References: <316110@nixpkgs.nixlore.dev> <316110.patch.c649478ee981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316110#discussion_r2094469386
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoolman/frontend.nix b/pkgs/by-name/sp/spoolman/frontend.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildNpmPackage {
> +  pname = "spoolman-frontend";
> +
> +  inherit (common) version;
> +
> +  src = "${common.src}/client";
> +
> +  npmDepsHash = "sha256-+DDG0/T31xNcuBQprwmgjtGWsdxGkxFln0dekL0HT2Q=";

```suggestion
  npmDepsHash = "sha256-E4DvEOSHfwwM0C+vTRMDQbCNv2IDyFOFwfqszrI+uOA=";
```
