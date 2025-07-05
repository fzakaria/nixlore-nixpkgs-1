From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] similarity: init at 0.2.4
Date: Sat, 05 Jul 2025 12:54:09 +0000
Message-ID: <419901.rc2187223226@nixpkgs.nixlore.dev>
In-Reply-To: <419901.rc2187033530@nixpkgs.nixlore.dev>
References: <419901@nixpkgs.nixlore.dev> <419901.rc2187033530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419901#discussion_r2187223226
X-GitHub-Login: TomaSajt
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

Originally, there was only the `similarity-ts` executable, but now there is also `similarity-rs` and `similarity-py`.

I don't think we can set a good `mainProgram`
