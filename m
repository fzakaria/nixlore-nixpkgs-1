From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Wed, 31 Jul 2024 02:11:38 +0000
Message-ID: <279011.rc1697803545@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1557566704@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1557566704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1697803545
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    cp -r $node_modules node_modules
> +    chmod -R +w node_modules
> +
> +    runHook postConfigure
> +  '';

Not blocking, but it would be interesting to document this.
