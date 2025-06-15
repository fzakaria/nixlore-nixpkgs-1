From: "MikeHorn-git" <MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-explorer: init at 20241004
Date: Sun, 15 Jun 2025 07:58:31 +0000
Message-ID: <412430.rc2147483875@nixpkgs.nixlore.dev>
In-Reply-To: <412430.patch.b95ebf614c2c@nixpkgs.nixlore.dev>
References: <412430@nixpkgs.nixlore.dev> <412430.patch.b95ebf614c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412430#discussion_r2147483875
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-explorer/package.nix b/pkgs/by-name/do/docker-explorer/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    description = "Forensicate offline docker acquisitions";
> +    homepage = "https://github.com/google/docker-explorer";
> +    changelog = "https://github.com/google/docker-explorer/releases/tag/${version}";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ mikehorn ];
> +    mainProgram = "de.py";

It's seem to be the more explicit.
