From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homer: init 24.11.4
Date: Fri, 22 Nov 2024 20:49:04 +0000
Message-ID: <354293.rc1854640690@nixpkgs.nixlore.dev>
In-Reply-To: <354293.rc1853121162@nixpkgs.nixlore.dev>
References: <354293@nixpkgs.nixlore.dev> <354293.rc1853121162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354293#discussion_r1854640690
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      version
> +      src
> +      patches
> +      ;
> +    hash = "sha256-5unoY8lPaX9sZAJEBICpxSddwLV8liK1tbamB2ulvew=";
> +  };
> +
> +  patches = [ ./sass-embedded.patch ];

would this be enough: "# Enables specifying a custom Sass compiler binary path via `SASS_EMBEDDED_BIN_PATH` environment variable."
