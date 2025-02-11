From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Tue, 11 Feb 2025 20:43:21 +0000
Message-ID: <353386.rc1951575101@nixpkgs.nixlore.dev>
In-Reply-To: <353386.rc1948251635@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.rc1948251635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1951575101
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      pydantic-settings
> +      httpx
> +      textual-autocomplete
> +      textual
> +    ]
> +    ++ httpx.optional-dependencies.brotli
> +    ++ textual.optional-dependencies.syntax;
> +

Ok, thanks for the report.
Definitely drop `versionCheckHook` then, and also `pytestCheckHook` if it feels to complex.
