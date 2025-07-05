From: "airRnot1106" <airRnot1106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] similarity: init at 0.2.4
Date: Sat, 05 Jul 2025 13:38:24 +0000
Message-ID: <419901.rc2187276700@nixpkgs.nixlore.dev>
In-Reply-To: <419901.rc2187033530@nixpkgs.nixlore.dev>
References: <419901@nixpkgs.nixlore.dev> <419901.rc2187033530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419901#discussion_r2187276700
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/similarity/package.nix b/pkgs/by-name/si/similarity/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Code similarity detection tool";
> +    homepage = "https://github.com/mizchi/similarity";
> +    changelog = "https://github.com/mizchi/similarity/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ airrnot ];

Thanks for the additional explanation.
