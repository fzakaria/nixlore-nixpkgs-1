From: "mattkang" <mattkang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mdformat-wikilink: init at 0.2.0
Date: Fri, 09 Aug 2024 18:33:23 +0000
Message-ID: <331006.rc1711969542@nixpkgs.nixlore.dev>
In-Reply-To: <331006.rc1706375817@nixpkgs.nixlore.dev>
References: <331006@nixpkgs.nixlore.dev> <331006.rc1706375817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331006#discussion_r1711969542
X-GitHub-Login: mattkang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-wikilink/default.nix b/pkgs/development/python-modules/mdformat-wikilink/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "mdformat-wikilink";
> +    rev = "v${version}";
> +    hash = "sha256-KOPh9iZfb3GCvslQeYBgqNaOyqtWi2llkaiWE7nmcJo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +    pytest-cov

Seeing that there might be an issue with this as reported by the `ofborg` build. Do you have any suggestions?
