From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallrizz: init at 1.4.0
Date: Wed, 14 Jan 2026 15:32:26 +0000
Message-ID: <418368.rc2690941928@nixpkgs.nixlore.dev>
In-Reply-To: <418368.rc2650151583@nixpkgs.nixlore.dev>
References: <418368@nixpkgs.nixlore.dev> <418368.rc2650151583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418368#discussion_r2690941928
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wallrizz/package.nix b/pkgs/by-name/wa/wallrizz/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    cp -r ${qjsExtLib} ../qjs-ext-lib
> +    cp -r ${justjs-scripts} ../justjs
> +
> +    cd src

added sourceRoot and move cp calls to preConfigure
