From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: 4.0.0 -> 4.0.2
Date: Mon, 18 Nov 2024 10:01:20 +0000
Message-ID: <353679.rc1846219893@nixpkgs.nixlore.dev>
In-Reply-To: <353679.rc1830359594@nixpkgs.nixlore.dev>
References: <353679@nixpkgs.nixlore.dev> <353679.rc1830359594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353679#discussion_r1846219893
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaufkauflist/package.nix b/pkgs/by-name/ka/kaufkauflist/package.nix
> @@ -1,37 +1,44 @@
> [...]
> +            owner = "evanw";
> +            repo = "esbuild";
> +            rev = "v${version}";
> +            hash = "sha256-NUwjzOpHA0Ijuh0E69KXx8YVS5GTnKmob9HepqugbIU=";
> +          };
> +          vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
> +        }
> +      );

okie, it's updated now to 0.21.5
