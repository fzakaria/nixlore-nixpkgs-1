From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-tui: init at 0.1.20
Date: Fri, 08 Nov 2024 09:56:18 +0000
Message-ID: <354307.rc1834048973@nixpkgs.nixlore.dev>
In-Reply-To: <354307.rc1833990871@nixpkgs.nixlore.dev>
References: <354307@nixpkgs.nixlore.dev> <354307.rc1833990871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354307#discussion_r1834048973
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crates-tui/package.nix b/pkgs/by-name/cr/crates-tui/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "TUI for exploring crates.io using Ratatui";
> +    homepage = "https://github.com/ratatui/crates-tui";
> +    license = with lib.licenses; [ mit ];

I prefer it this way since it allows for more licenses to be added in the future (besides, `meta.license` is a misleading name anyway)
