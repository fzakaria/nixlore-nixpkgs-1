From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebook: init at 0.2.9
Date: Fri, 18 Apr 2025 14:48:04 +0000
Message-ID: <398406.rc2050731791@nixpkgs.nixlore.dev>
In-Reply-To: <398406.rc2048399505@nixpkgs.nixlore.dev>
References: <398406@nixpkgs.nixlore.dev> <398406.rc2048399505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398406#discussion_r2050731791
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebook/package.nix b/pkgs/by-name/co/codebook/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "Unholy spellchecker for code";
> +    homepage = "https://github.com/blopker/codebook";
> +    changelog = "https://github.com/blopker/codebook/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      jpds
> +    ];
> +    platforms = with lib.platforms; unix ++ windows;

Using `nixpkgs-review`, only the `codebook-lsp` binary was built.
I guess the `mainProgram` can be reverted back to point to `codebook-lsp`.
