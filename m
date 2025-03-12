From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-diffutils: init at 0.4.2
Date: Wed, 12 Mar 2025 21:45:38 +0000
Message-ID: <389354.rc1992338961@nixpkgs.nixlore.dev>
In-Reply-To: <389354.patch.e18b38b478d4@nixpkgs.nixlore.dev>
References: <389354@nixpkgs.nixlore.dev> <389354.patch.e18b38b478d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389354#discussion_r1992338961
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-diffutils/package.nix b/pkgs/by-name/uu/uutils-diffutils/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = {
> +    description = "Drop-in replacement of diffutils in Rust";
> +    homepage = "https://github.com/uutils/diffutils";
> +    changelog = "https://github.com/uutils/diffutils/releases/tag/${finalAttrs.version}";
> +    maintainers = with lib.maintainers; [ drupol ];
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;

No specific `mainProgram`?
