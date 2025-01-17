From: "wintermute-cell" <wintermute-cell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dam: init at 0-unstable-2024-11-10
Date: Fri, 17 Jan 2025 11:22:47 +0000
Message-ID: <369971.rc1920041987@nixpkgs.nixlore.dev>
In-Reply-To: <369971.rc1901106307@nixpkgs.nixlore.dev>
References: <369971@nixpkgs.nixlore.dev> <369971.rc1901106307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369971#discussion_r1920041987
X-GitHub-Login: wintermute-cell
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

thank you, I think I got how the maintainers field works now!
