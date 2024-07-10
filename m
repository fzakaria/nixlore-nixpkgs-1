From: "nwhirschfeld" <nwhirschfeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-cli: init at 0-unstable-2024-02-24
Date: Wed, 10 Jul 2024 15:22:20 +0000
Message-ID: <326131.rc1672506748@nixpkgs.nixlore.dev>
In-Reply-To: <326131.rc1672440434@nixpkgs.nixlore.dev>
References: <326131@nixpkgs.nixlore.dev> <326131.rc1672440434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326131#discussion_r1672506748
X-GitHub-Login: nwhirschfeld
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

Thanks a lot for your feedback. I'm new to this ecosystem and I'm very happy to improve my contributions over time.
This issue appeared, as I blindly followed the example for shell scripts in the wiki over [here](https://nixos.wiki/wiki/Shell_Scripts#Packaging).
