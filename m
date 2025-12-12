From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 12 Dec 2025 03:35:29 +0000
Message-ID: <408414.rc2612806240@nixpkgs.nixlore.dev>
In-Reply-To: <408414.rc2460739329@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.rc2460739329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2612806240
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/README.md b/pkgs/development/tools/parsing/tree-sitter/grammars/README.md
> @@ -0,0 +1,105 @@
> [...]
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      kimburgess
> +    ];
> +  };
> +}
> +```
> +

That's a good idea. I'm unsure about highlighting the bulk update though. IMO it would be better to orient people towards focused / intentional version bumps rather than updating the world. Happy to take preference from you and the other maintainers on that approach.
