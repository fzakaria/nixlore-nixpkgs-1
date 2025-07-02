From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-full: Typst environment with a full set of Typst packages
Date: Wed, 02 Jul 2025 06:37:20 +0000
Message-ID: <421686.rc2179239201@nixpkgs.nixlore.dev>
In-Reply-To: <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev> <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686#discussion_r2179239201
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-full/package.nix b/pkgs/by-name/ty/typst-full/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = {
> +    command = [ updateTypstFull ];
> +    supportedFeatures = [ "commit" ];
> +  };
> +
> +  meta = typst.meta;

```suggestion
  inherit (typst) meta;
```
