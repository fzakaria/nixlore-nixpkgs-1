From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Wed, 05 Mar 2025 11:04:55 +0000
Message-ID: <375328.rc1981178448@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1975246741@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1975246741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1981178448
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromGitea {
> +    fetchSubmodules = true;
> +    domain = "codeberg.org";
> +    owner = "xrsh";
> +    repo = "xrsh";
> +    url = "https://codeberg.org/xrsh/xrsh.git";
> +    rev = "435ac2fc51d5966a86607bb5ede3661a210157d4";
> +    hash = "sha256-g+YxeExomlWHF7suzlPjUlZe6eXa9MPA10bCoifQO1I=";

Resolved: Changed version base to `0`, since `unstableGitUpdater` cannot handle non-tag versioning.
