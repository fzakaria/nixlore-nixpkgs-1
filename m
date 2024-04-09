From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fernglas: init at 0.2.1
Date: Tue, 09 Apr 2024 20:56:19 +0000
Message-ID: <297416.rc1558279943@nixpkgs.nixlore.dev>
In-Reply-To: <297416.patch.a9a37884b41e@nixpkgs.nixlore.dev>
References: <297416@nixpkgs.nixlore.dev> <297416.patch.a9a37884b41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297416#discussion_r1558279943
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fernglas/package.nix b/pkgs/by-name/fe/fernglas/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    FERNGLAS_VERSION=${version} FERNGLAS_COMMIT=${src.rev} node_modules/.bin/webpack
> +    cp -r dist/ ../static
> +
> +    popd
> +  '';
> +
> +  meta = with lib; {

`mainProgram = "fernglas";`
