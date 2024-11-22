From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homer: init 24.11.4
Date: Fri, 22 Nov 2024 00:35:13 +0000
Message-ID: <354293.rc1853121162@nixpkgs.nixlore.dev>
In-Reply-To: <354293.patch.988b26f3eef6@nixpkgs.nixlore.dev>
References: <354293@nixpkgs.nixlore.dev> <354293.patch.988b26f3eef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354293#discussion_r1853121162
X-GitHub-Login: PatrickDaG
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

From skimming the patch I'm not really sure what it does, or why its needed. Maybe add a short comment explaining to make it easier for future maintainers.
