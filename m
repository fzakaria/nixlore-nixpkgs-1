From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: deprecate accidental `lib.types` aliases
Date: Tue, 10 Jun 2025 19:43:38 +0000
Message-ID: <415666.rc2138650112@nixpkgs.nixlore.dev>
In-Reply-To: <415666.patch.feef690b05cf@nixpkgs.nixlore.dev>
References: <415666@nixpkgs.nixlore.dev> <415666.patch.feef690b05cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415666#discussion_r2138650112
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1,5 +1,46 @@
> [...]
> +          nullOr
> +          oneOf
> +          path
> +          str
> +          ;
> +      };
> +in
> +lib.optionalAttrs pkgs.config.allowAliases aliases

If I understand correctly, we could also accept `config` in the inputs alongside `pkgs`. I'd prefer that unless there's some strong reason to avoid it.
