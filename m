From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rdio-scanner: init at 6.6.3
Date: Fri, 12 Jul 2024 10:13:35 +0000
Message-ID: <319249.rc1675637408@nixpkgs.nixlore.dev>
In-Reply-To: <319249.patch.c561517d145a@nixpkgs.nixlore.dev>
References: <319249@nixpkgs.nixlore.dev> <319249.patch.c561517d145a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319249#discussion_r1675637408
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdio-scanner/package.nix b/pkgs/by-name/rd/rdio-scanner/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    pname = "rdio-scanner-client";
> +    inherit version src;
> +    patches = [ ./angular-outpath.patch ];
> +    sourceRoot = "${src.name}/client";
> +    npmDepsHash = "sha256-BmW4MUWhZflzBhsBqI2X52dtMtCVm+LgzTI7J8/B3OU=";
> +    postInstall = ''
> +      mkdir -p $out
> +      cp -r /build/webapp $out

Same as above
