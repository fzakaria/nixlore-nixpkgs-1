From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binary: init at 0.3
Date: Mon, 24 Jun 2024 22:59:41 +0000
Message-ID: <322087.rc1651742884@nixpkgs.nixlore.dev>
In-Reply-To: <322087.rc1650710726@nixpkgs.nixlore.dev>
References: <322087@nixpkgs.nixlore.dev> <322087.rc1650710726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322087#discussion_r1651742884
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ninja,
> +  pkg-config,
> +  wrapGAppsHook4,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "binary";
> +  version = "0.3";
> +  pyproject = false;

i've applied the change for now, but i'm a bit confused by this suggestion with https://github.com/NixOS/nixpkgs/issues/253154. is this (eventual) deprecation not meant to affect packages that use a non python-based build system like in this case? cc @figsoda
