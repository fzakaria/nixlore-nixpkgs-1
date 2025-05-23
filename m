From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] andcli: init at 2.1.3
Date: Fri, 23 May 2025 13:09:20 +0000
Message-ID: <404465.rc2104556344@nixpkgs.nixlore.dev>
In-Reply-To: <404465.patch.007a2be65fdd@nixpkgs.nixlore.dev>
References: <404465@nixpkgs.nixlore.dev> <404465.patch.007a2be65fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404465#discussion_r2104556344
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/andcli/package.nix b/pkgs/by-name/an/andcli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  vendorHash = "sha256-C5XW3nxTUjcH6YaFYSxuKdtMF5SvrbOjErWIQXNwSJA=";
> +
> +  meta = {
> +    homepage = "https://github.com/tjblackheart/andcli";
> +    description = "2FA TUI for your shell";
> +    changelog = "https://github.com/tjblackheart/andcli/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Cameo007 ];

missing `mainProgram`
