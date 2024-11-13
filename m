From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fyi: init at 1.0.4
Date: Wed, 13 Nov 2024 02:39:47 +0000
Message-ID: <332964.rc1839297984@nixpkgs.nixlore.dev>
In-Reply-To: <332964.rc1838761736@nixpkgs.nixlore.dev>
References: <332964@nixpkgs.nixlore.dev> <332964.rc1838761736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332964#discussion_r1839297984
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyi/package.nix b/pkgs/by-name/fy/fyi/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = {
> +    changelog = "https://codeberg.org/dnkl/fyi/releases/tag/${finalAttrs.version}";
> +    description = "Command line utility to create desktop notifications";
> +    homepage = "https://codeberg.org/dnkl/fyi";
> +    license = [ lib.licenses.mit ];
> +    mainProgram = "fyi";
> +    maintainers = with lib.maintainers; [ marnym ];
> +    platforms = lib.platforms.linux;

Why is this pattern better?
