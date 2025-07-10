From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] maplestory-cursor: init at 1.0.0
Date: Thu, 10 Jul 2025 00:50:48 +0000
Message-ID: <423912.rc2196269494@nixpkgs.nixlore.dev>
In-Reply-To: <423912.r3003495428@nixpkgs.nixlore.dev>
References: <423912@nixpkgs.nixlore.dev> <423912.r3003495428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423912#discussion_r2196269494
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maplestory-cursor/package.nix b/pkgs/by-name/ma/maplestory-cursor/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # build deps
> +  clickgen,
> +  python3Packages,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "maplestory-cursor";
> +  version = "1.0.0";

Version not specified at all, use unstable versioning or assign a version in repo (version file, version as an attribute inside a file, as tag, ...)

```suggestion
  version = "0-unstable-2025-07-09";
```
