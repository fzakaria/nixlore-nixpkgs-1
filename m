From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wild: init at 0.5.0
Date: Mon, 02 Jun 2025 02:17:46 +0000
Message-ID: <412558.rc2119876903@nixpkgs.nixlore.dev>
In-Reply-To: <412558.patch.45cebcb0132b@nixpkgs.nixlore.dev>
References: <412558@nixpkgs.nixlore.dev> <412558.patch.45cebcb0132b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412558#discussion_r2119876903
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wild/package.nix b/pkgs/by-name/wi/wild/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "wild";
> +    tag = finalAttrs.version;
> +    hash = "sha256-tVGvSd4aege3xz/CrEl98AwuEJlsM3nVVG0urTSajFQ=";
> +  };
> +
> +  cargoHash = "sha256-dXIYJfjz6okiLJuX4ZHu0Ft2/9XDjCrvvl/eqeuvBkU=";
> +
> +  # Integration tests need lld

`nativeCheckInputs = [ lld ];`?
