From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exomizer: init at 3.1.2
Date: Mon, 07 Jul 2025 16:14:03 +0000
Message-ID: <423236.rc2190512202@nixpkgs.nixlore.dev>
In-Reply-To: <423236.rc2190481014@nixpkgs.nixlore.dev>
References: <423236@nixpkgs.nixlore.dev> <423236.rc2190481014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423236#discussion_r2190512202
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exomizer/package.nix b/pkgs/by-name/ex/exomizer/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/src";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp {exomizer,exobasic} $out/bin
> +  '';

Nice catch, thanks
