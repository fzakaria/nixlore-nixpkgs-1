From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Sun, 22 Dec 2024 20:29:42 +0000
Message-ID: <367042.rc1895048614@nixpkgs.nixlore.dev>
In-Reply-To: <367042.patch.7567d65ca9df@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.patch.7567d65ca9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1895048614
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A TUI and CLI to manage your Servarrs";
> +    homepage = "https://github.com/Dark-Alex-17/managarr";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.IncredibleLaser ];

Add `mainProgram = "managarr"`.
