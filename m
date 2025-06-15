From: "MikeHorn-git" <MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regrippy: init at 2.0.1
Date: Sun, 15 Jun 2025 08:04:44 +0000
Message-ID: <412366.rc2147485066@nixpkgs.nixlore.dev>
In-Reply-To: <412366.rc2135993926@nixpkgs.nixlore.dev>
References: <412366@nixpkgs.nixlore.dev> <412366.rc2135993926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412366#discussion_r2147485066
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regrippy/package.nix b/pkgs/by-name/re/regrippy/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "Modern Python-3-based alternative to RegRipper";
> +    homepage = "https://github.com/airbus-cert/regrippy";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ mikehorn ];
> +    mainProgram = "regrip.py";

Ok, so I need to add a ```installPhase``` to rename the output ?
