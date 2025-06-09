From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sideswap: init at 1.8.0
Date: Mon, 09 Jun 2025 01:35:51 +0000
Message-ID: <415100.rc2134908154@nixpkgs.nixlore.dev>
In-Reply-To: <415100@nixpkgs.nixlore.dev>
References: <415100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415100#discussion_r2134908154
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsideswap-client/package.nix b/pkgs/by-name/li/libsideswap-client/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    # could not find repository at '/build/source/sideswap_client'.
> +    deepClone = false;
> +    leaveDotGit = true;
> +  };
> +
> +  cargoLock = {
> +    lockFile = src + "/Cargo.lock";
> +  };

Fixed
