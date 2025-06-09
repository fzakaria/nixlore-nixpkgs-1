From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sideswap: init at 1.8.0
Date: Mon, 09 Jun 2025 19:25:34 +0000
Message-ID: <415100.rc2136344569@nixpkgs.nixlore.dev>
In-Reply-To: <415100.rc2136320308@nixpkgs.nixlore.dev>
References: <415100@nixpkgs.nixlore.dev> <415100.rc2136320308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415100#discussion_r2136344569
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +        libsideswap-client
> +      ]
> +    }
> +  '';
> +
> +  # Expose the library so it could be built as "sideswap.lib".
> +  passthru = {
> +    lib = libsideswap-client;

I removed the `passthru`.
