From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.miss-hit: init at 0.9.44
Date: Sun, 09 Feb 2025 18:22:02 +0000
Message-ID: <376902.rc1948164014@nixpkgs.nixlore.dev>
In-Reply-To: <376902.rc1947979592@nixpkgs.nixlore.dev>
References: <376902@nixpkgs.nixlore.dev> <376902.rc1947979592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376902#discussion_r1948164014
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miss-hit-core/default.nix b/pkgs/development/python-modules/miss-hit-core/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  pythonImportsCheck = [
> +    "miss_hit_core"
> +  ];
> +
> +  meta = with lib; {

Reduces eval times as Nix doesn't have to check against everything
