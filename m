From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foodfetch: init at 0.1.1
Date: Mon, 07 Apr 2025 22:08:29 +0000
Message-ID: <396172.rc2032076815@nixpkgs.nixlore.dev>
In-Reply-To: <396172.patch.e16a290a9c13@nixpkgs.nixlore.dev>
References: <396172@nixpkgs.nixlore.dev> <396172.patch.e16a290a9c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396172#discussion_r2032076815
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foodfetch/package.nix b/pkgs/by-name/fo/foodfetch/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/noahfraiture/foodfetch/releases/tag/v${finalAttrs.version}";
> +    description = "Yet another fetch to quickly get recipes";
> +    homepage = "https://github.com/noahfraiture/foodfetch";
> +    license = lib.licenses.mit;

you also need to add yourself as a maintainer, both here and in [the maintainers list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer)
