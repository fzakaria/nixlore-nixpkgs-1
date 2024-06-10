From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metacubexd: init at 1.140.0
Date: Mon, 10 Jun 2024 10:45:08 +0000
Message-ID: <297721.rc1633039914@nixpkgs.nixlore.dev>
In-Reply-To: <297721.rc1633036872@nixpkgs.nixlore.dev>
References: <297721@nixpkgs.nixlore.dev> <297721.rc1633036872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297721#discussion_r1633039914
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metacubexd/package.nix b/pkgs/by-name/me/metacubexd/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cp -r ./dist $out
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Fair enough. going to merge it.
