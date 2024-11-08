From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-tui: init at 0.1.20
Date: Fri, 08 Nov 2024 09:17:54 +0000
Message-ID: <354307.rc1833990871@nixpkgs.nixlore.dev>
In-Reply-To: <354307.patch.19595c35d78c@nixpkgs.nixlore.dev>
References: <354307@nixpkgs.nixlore.dev> <354307.patch.19595c35d78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354307#discussion_r1833990871
X-GitHub-Login: Aleksanaa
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

```suggestion
    license = lib.licenses.mit;
```
