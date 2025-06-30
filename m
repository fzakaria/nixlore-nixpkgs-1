From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] similarity: init at 0.2.4
Date: Mon, 30 Jun 2025 16:11:45 +0000
Message-ID: <419901.rc2175444876@nixpkgs.nixlore.dev>
In-Reply-To: <419901.rc2175441557@nixpkgs.nixlore.dev>
References: <419901@nixpkgs.nixlore.dev> <419901.rc2175441557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419901#discussion_r2175444876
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

Also, sidenote: it doesn't seem like the CHANGELOG.md file is being updated, most of the changes are only listed in the release notes...
