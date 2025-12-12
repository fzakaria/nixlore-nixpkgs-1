From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 12 Dec 2025 17:17:12 +0000
Message-ID: <408414.rc2615006041@nixpkgs.nixlore.dev>
In-Reply-To: <408414.rc2460739329@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.rc2460739329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2615006041
X-GitHub-Login: nekowinston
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

IMO it'd be good to at least document the bulk update, since the update shell flags for that aren't really mentioned anywhere else ([GNOME](https://github.com/NixOS/nixpkgs/blob/ac1fd72ec0fdc8300b11ac55625c5a8b24c9ac46/doc/languages-frameworks/gnome.section.md?plain=1#L149) mentions it). I don't think there's a harm in bulk updates as long as we're checking that the grammars still work, but I agree that the tree-sitter maintainers should decide. :+1:
