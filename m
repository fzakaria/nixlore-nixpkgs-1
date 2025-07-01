From: "airRnot1106" <airRnot1106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] similarity: init at 0.2.4
Date: Tue, 01 Jul 2025 00:21:57 +0000
Message-ID: <419901.rc2176177212@nixpkgs.nixlore.dev>
In-Reply-To: <419901.rc2175441557@nixpkgs.nixlore.dev>
References: <419901@nixpkgs.nixlore.dev> <419901.rc2175441557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419901#discussion_r2176177212
X-GitHub-Login: airRnot1106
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

Thank you. I fixed it.
Indeed, it seems that CHANGELOG.md has not been updated...
