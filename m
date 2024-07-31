From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Wed, 31 Jul 2024 02:12:40 +0000
Message-ID: <279011.rc1697804071@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1697804071
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      inherit (nixosTests) gancio;
> +    };
> +  };
> +
> +  meta = {
> +    description = "Shared agenda for local communities, running on nodejs";
> +    homepage = "https://gancio.org/";
> +    changelog = "https://framagit.org/les/gancio/-/raw/v${version}/CHANGELOG.md?ref_type=tags";

I remember @Pandapip1 commented something about this changelog link style being fragile.
