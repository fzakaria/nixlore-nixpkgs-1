From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypercore: init at 11.7.0
Date: Sun, 04 May 2025 07:22:45 +0000
Message-ID: <403381.rc2072541392@nixpkgs.nixlore.dev>
In-Reply-To: <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
References: <403381@nixpkgs.nixlore.dev> <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403381#discussion_r2072541392
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypercore/package.nix b/pkgs/by-name/hy/hypercore/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Secure, distributed append-only log";
> +    homepage = "https://github.com/holepunchto/hypercore.git";
> +    license = lib.licenses.mit;
> +    teams = with lib.teams; [ ngi ];
> +    maintainers = [ lib.maintainers.goodylove ];

missing `mainProgram`
