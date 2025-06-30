From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] similarity: init at 0.2.4
Date: Mon, 30 Jun 2025 16:09:48 +0000
Message-ID: <419901.rc2175441557@nixpkgs.nixlore.dev>
In-Reply-To: <419901.patch.91fa73c0a8ac@nixpkgs.nixlore.dev>
References: <419901@nixpkgs.nixlore.dev> <419901.patch.91fa73c0a8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419901#discussion_r2175441557
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/similarity/package.nix b/pkgs/by-name/si/similarity/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Code similarity detection tool";
> +    homepage = "https://github.com/mizchi/similarity";
> +    changelog = "https://github.com/mizchi/similarity/blob/${finalAttrs.version}/CHANGELOG.md";

The link is wrong:
The `v` is missing from before finalAttrs.version.
(You could also use finalAttrs.src.rev or finalAttrs.src.tag directly)
I don't really care which one you go with.
