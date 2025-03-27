From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artisan: init at 3.1.0
Date: Thu, 27 Mar 2025 20:37:24 +0000
Message-ID: <393753.rc2017569486@nixpkgs.nixlore.dev>
In-Reply-To: <393753.patch.35def808e746@nixpkgs.nixlore.dev>
References: <393753@nixpkgs.nixlore.dev> <393753.patch.35def808e746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393753#discussion_r2017569486
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  inherit pname version src;
> +
> +  appimageContents = appimageTools.extract {
> +    inherit pname version src;
> +  };
> +
> +  extraInstallCommands = ''
> +    # mv $out/bin/${pname}-${version} $out/bin/${pname}

Dead code?
