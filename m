From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-cli: init at 0-unstable-2024-02-24
Date: Wed, 10 Jul 2024 15:48:24 +0000
Message-ID: <326131.rc1672551307@nixpkgs.nixlore.dev>
In-Reply-To: <326131.rc1672440434@nixpkgs.nixlore.dev>
References: <326131@nixpkgs.nixlore.dev> <326131.rc1672440434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326131#discussion_r1672551307
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Zepmann";
> +    repo = "lldap-cli";
> +    rev = "d1fe50006c4a3a1796d4fb2d73d8c8dcfc875fd5";
> +    hash = "sha256-ZKRTYdgtOfV7TgpaVKLhYrCttYvB/bUexMshmmF8NyY=";
> +  };
> +
> +  buildInputs = [ bash coreutils gnugrep gnused jq curl ];

For future reference, the wiki is often out-of-date, though this is a good first PR.
