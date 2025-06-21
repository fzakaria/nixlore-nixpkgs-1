From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tombi: init at 0.4.9
Date: Sat, 21 Jun 2025 16:21:58 +0000
Message-ID: <418057.rc2160076516@nixpkgs.nixlore.dev>
In-Reply-To: <418057.rc2156429035@nixpkgs.nixlore.dev>
References: <418057@nixpkgs.nixlore.dev> <418057.rc2156429035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418057#discussion_r2160076516
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cargoBuildFlags = [ "--package tombi-cli" ];
> +  cargoHash = "sha256-Pa8DBsXIJ4BKOMExKJNWbLBU4gt58/XHfe219434uaw=";
> +
> +  meta = with lib; {
> +    description = "TOML Formatter / Linter / Language Server";
> +    homepage = "https://github.com/tombi-toml/tombi";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ psibi ];

Fixed, thanks!
