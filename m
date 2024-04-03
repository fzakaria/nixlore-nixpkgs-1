From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ternimal: init at 0.1.0-unstable-2017-12-31
Date: Wed, 03 Apr 2024 09:41:30 +0000
Message-ID: <301145.rc1549363936@nixpkgs.nixlore.dev>
In-Reply-To: <301145.patch.6ef0689a2d2f@nixpkgs.nixlore.dev>
References: <301145@nixpkgs.nixlore.dev> <301145.patch.6ef0689a2d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301145#discussion_r1549363936
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/ternimal/package.nix b/pkgs/by-name/te/ternimal/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  meta = {
> +    description = "Simulate a lifeform in the terminal";
> +    homepage = "https://github.com/p-e-w/ternimal";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ anomalocaris ];

`meta.platforms` isn't set.

https://github.com/NixOS/nixpkgs/tree/master/pkgs#new-packages
