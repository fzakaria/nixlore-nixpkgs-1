From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dam: init at 0-unstable-2024-11-10
Date: Thu, 02 Jan 2025 17:33:46 +0000
Message-ID: <369971.rc1901106307@nixpkgs.nixlore.dev>
In-Reply-To: <369971.patch.d6d82941612c@nixpkgs.nixlore.dev>
References: <369971@nixpkgs.nixlore.dev> <369971.patch.d6d82941612c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369971#discussion_r1901106307
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dam/package.nix b/pkgs/by-name/da/dam/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Itsy-bitsy dwm-esque bar for river";
> +    homepage = "https://codeberg.org/sewn/dam";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ "sewn" "wintermute-cell" ];

CI is failing due to `meta.maintainers` that requires a list of maintainers defined within the `maintainers/maintainers-list.nix`
