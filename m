From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devdash: init at 0.5.0
Date: Fri, 20 Oct 2023 22:14:48 +0000
Message-ID: <262336.rc1367521516@nixpkgs.nixlore.dev>
In-Reply-To: <262336.rc1367469190@nixpkgs.nixlore.dev>
References: <262336@nixpkgs.nixlore.dev> <262336.rc1367469190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262336#discussion_r1367521516
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devdash/package.nix b/pkgs/by-name/de/devdash/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "devdash";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-RUPpgMVl9Cm8uhztdfKnuQ6KdMn9m9PewlT59NnTSiY=";
> +  };
> +
> +  vendorHash = "sha256-xuc8rAkyCInNFxs5itwabqBe4CPg/sAuhcTJsapx7Q8=";
> +
> +  ldFlags = [

This lead to #262390
