From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastfetch: 2.20.0 -> 2.21.0
Date: Mon, 05 Aug 2024 14:39:08 +0000
Message-ID: <332464.rc1704225913@nixpkgs.nixlore.dev>
In-Reply-To: <332464.patch.ca9a18769fe9@nixpkgs.nixlore.dev>
References: <332464@nixpkgs.nixlore.dev> <332464.patch.ca9a18769fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332464#discussion_r1704225913
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -162,8 +171,12 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
>      homepage = "https://github.com/fastfetch-cli/fastfetch";
> +    changelog = "https://github.com/fastfetch-cli/fastfetch/releases/tag/${finalAttrs.version}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ khaneliman ];
> +    maintainers = with lib.maintainers; [
> +      luftmensch-luftmensch
> +      khaneliman
> +    ];

This change shouldn't be in the nixfmt commit
