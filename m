From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paisa: init at 0.7.3
Date: Tue, 01 Jul 2025 16:08:31 +0000
Message-ID: <421235.rc2178010782@nixpkgs.nixlore.dev>
In-Reply-To: <421235.patch.a5531469e5d8@nixpkgs.nixlore.dev>
References: <421235@nixpkgs.nixlore.dev> <421235.patch.a5531469e5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421235#discussion_r2178010782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paisa/package.nix b/pkgs/by-name/pa/paisa/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-nJpyqEOlXNvnMvheWtfUMARBgQRk8TpXHyVsXDxJ3oo=";
> +  };
> +
> +  subPackages = [ "." ];
> +
> +  vendorHash = "sha256-KnHJ6+aMahTeNdbRcRAgBERGVYen/tM/tDcFI/NyLdE=";
> +  frontend = buildNpmPackage' {

Would be nice to expose this into passthru for compressDrvWeb
