From: "sernl" <sernl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yao-pkg: init at 6.1.1
Date: Sat, 07 Dec 2024 09:27:41 +0000
Message-ID: <362297.rc1874384482@nixpkgs.nixlore.dev>
In-Reply-To: <362297.rc1874055399@nixpkgs.nixlore.dev>
References: <362297@nixpkgs.nixlore.dev> <362297.rc1874055399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362297#discussion_r1874384482
X-GitHub-Login: sernl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yao-pkg/package.nix b/pkgs/by-name/ya/yao-pkg/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +      makeWrapper "${nodejs}/bin/node" "$out/bin/pkg" \
> +        --add-flags "$out/lib/node_modules/pkg/lib-es5/bin.js"
> +
> +      runHook postInstall
> +    '';
> +
> +  meta = with lib; {

Have applied this
