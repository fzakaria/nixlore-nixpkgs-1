From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Wed, 07 May 2025 06:13:40 +0000
Message-ID: <395892.rc2076863983@nixpkgs.nixlore.dev>
In-Reply-To: <395892.rc2076420383@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev> <395892.rc2076420383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#discussion_r2076863983
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    changelog = "https://github.com/JohnnyMorganz/luau-lsp/blob/${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      anninzy
> +      HeitorAugustoLN
> +    ];
> +    mainProgram = "luau-lsp";
> +    platforms = lib.platforms.all;

Not much. The error message is slightly less confusing.
