From: "damidoug" <damidoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add aarch64-darwin/x68_64-darwin support.
Date: Sun, 29 Dec 2024 10:23:15 +0000
Message-ID: <368638.rc1899103294@nixpkgs.nixlore.dev>
In-Reply-To: <368638.rc1898973868@nixpkgs.nixlore.dev>
References: <368638@nixpkgs.nixlore.dev> <368638.rc1898973868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368638#discussion_r1899103294
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -21,202 +23,237 @@
> [...]
> +      undmg
> +      makeBinaryWrapper
> +    ];
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/Applications $out/bin
> +      cp -r bitwarden.app $out/Applications

macOS is not case sensitive, I tested it and had no problems.
