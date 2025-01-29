From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] di-tui: init at 1.11.1
Date: Wed, 29 Jan 2025 07:24:24 +0000
Message-ID: <370001.rc1933374157@nixpkgs.nixlore.dev>
In-Reply-To: <370001.patch.48d96f4be3f3@nixpkgs.nixlore.dev>
References: <370001@nixpkgs.nixlore.dev> <370001.patch.48d96f4be3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370001#discussion_r1933374157
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/di-tui/package.nix b/pkgs/by-name/di/di-tui/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "di-tui";
> +    tag = "v${version}";
> +    hash = "sha256-jX+2wdnkJPEtCWoMNbwgn3c+LsEktYa5lIfSXY0Wsew=";
> +  };
> +
> +  vendorHash = "sha256-b7dG0nSjPQpjWUbOlIxWudPZWKqtq96sQaJxKvsQT9I=";
> +
> +  passthru.updateScript = pkgs.nix-update-script { };

```suggestion
  passthru.updateScript = nix-update-script { };
```
