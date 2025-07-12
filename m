From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 15.3.1
Date: Sat, 12 Jul 2025 05:40:26 +0000
Message-ID: <424476.rc2202336040@nixpkgs.nixlore.dev>
In-Reply-To: <424476.patch.f6f7ec485ba6@nixpkgs.nixlore.dev>
References: <424476@nixpkgs.nixlore.dev> <424476.patch.f6f7ec485ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424476#discussion_r2202336040
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +      - JSON and table output formats
> +      - Live monitoring capabilities
> +      - Model Context Protocol (MCP) server integration
> +    '';
> +    homepage = "https://github.com/ryoppippi/ccusage";
> +    changelog = "https://github.com/ryoppippi/ccusage/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

> [!IMPORTANT]
> Nuh-uh, you can't submit an orphaned package. Add yourself (highly preferably) and/or another willing person (optionally)
