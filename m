From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: deprecate accidental `lib.types` aliases
Date: Tue, 10 Jun 2025 19:48:29 +0000
Message-ID: <415666.rc2138656729@nixpkgs.nixlore.dev>
In-Reply-To: <415666.patch.feef690b05cf@nixpkgs.nixlore.dev>
References: <415666@nixpkgs.nixlore.dev> <415666.patch.feef690b05cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415666#discussion_r2138656729
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1,5 +1,46 @@
> [...]
> +          int
> +          listOf
> +          luaInline
> +          nonEmptyListOf
> +          nullOr
> +          oneOf
> +          path
> +          str

```suggestion
          attrsOf
          bool
          coercedTo
          either
          float
          int
          listOf
          luaInline
          mkOptionType
          nonEmptyListOf
          nullOr
          oneOf
          path
          str
```
