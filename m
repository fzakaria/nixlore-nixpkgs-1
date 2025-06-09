From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sideswap: init at 1.8.0
Date: Mon, 09 Jun 2025 01:29:52 +0000
Message-ID: <415100.rc2134901094@nixpkgs.nixlore.dev>
In-Reply-To: <415100@nixpkgs.nixlore.dev>
References: <415100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415100#discussion_r2134901094
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsideswap-client/default.nix b/pkgs/by-name/li/libsideswap-client/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "libsideswap-client";
> +  version = "unstable-2025-06-05";
> +
> +  # This version is pinned in https://github.com/sideswap-io/sideswapclient/blob/v1.8.0/deploy/build_linux.sh
> +  src = fetchgit {
> +    url = "https://github.com/sideswap-io/sideswap_rust.git";
> +    rev = "0ba7485f77c86d1a6ae64a0cfedba22afe4ed98a";
> +    sha256 = "sha256-ARtvXY/bbZ9jdOmwRp7KykokJLKReAGzFzyCXaSYNwA=";

Fixed
