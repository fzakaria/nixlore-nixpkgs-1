From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.array-api-compat: init at 1.8
Date: Sat, 17 Aug 2024 21:24:14 +0000
Message-ID: <334997.rc1720835825@nixpkgs.nixlore.dev>
In-Reply-To: <334997.rc1719586296@nixpkgs.nixlore.dev>
References: <334997@nixpkgs.nixlore.dev> <334997.rc1719586296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334997#discussion_r1720835825
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/array-api-compat/default.nix b/pkgs/development/python-modules/array-api-compat/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    runHook preCheck
> +    python -m pytest -k 'not cupy'
> +    runHook postCheck
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

nixpkgs is a huge project with thousands of contributors, not everyone can be across everything, but it's fine, we just trying to do our best
