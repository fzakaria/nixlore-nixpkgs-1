From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Wed, 21 May 2025 20:54:55 +0000
Message-ID: <401584.rc2101148521@nixpkgs.nixlore.dev>
In-Reply-To: <401584.patch.cfc0080deeeb@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.patch.cfc0080deeeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2101148521
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/opencloud-eu/desktop/releases/tag/v${finalAttrs.version}";
> +    description = "Desktop Application for OpenCloud";
> +    downloadPage = "https://github.com/opencloud-eu/desktop";
> +    homepage = "https://opencloud.eu/en";
> +    license = lib.licenses.gpl2Only;

```suggestion
    license = lib.licenses.gpl2Plus;
