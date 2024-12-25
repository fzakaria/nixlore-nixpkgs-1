From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ietf-cli: init at v1.27
Date: Wed, 25 Dec 2024 08:16:55 +0000
Message-ID: <367404.rc1897190839@nixpkgs.nixlore.dev>
In-Reply-To: <367404.patch.f96f1bc474e0@nixpkgs.nixlore.dev>
References: <367404@nixpkgs.nixlore.dev> <367404.patch.f96f1bc474e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367404#discussion_r1897190839
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ietf-cli/package.nix b/pkgs/by-name/ie/ietf-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  python3,
> +  rsync,
> +  nix-update-script,
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  name = "ietf-cli";
> +  version = "1.27";
> +  format = "other";

`format = "other"` is deprecated — use `pyproject = false;` instead
