From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.1.1 (and dependencies)
Date: Wed, 20 Mar 2024 15:50:19 +0000
Message-ID: <295583.rc1532343785@nixpkgs.nixlore.dev>
In-Reply-To: <295583.patch.0a4952e086b9@nixpkgs.nixlore.dev>
References: <295583@nixpkgs.nixlore.dev> <295583.patch.0a4952e086b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295583#discussion_r1532343785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devtoolbox/package.nix b/pkgs/by-name/de/devtoolbox/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +, gcr_4
> +, gdk-pixbuf
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "devtoolbox";
> +  version = "1.1.1";
> +  pyproject = false;

```suggestion
  pyproject = false; # uses meson
```
