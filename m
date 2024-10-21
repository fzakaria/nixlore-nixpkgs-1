From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angular-language-server: init at 18.2.0
Date: Mon, 21 Oct 2024 18:49:04 +0000
Message-ID: <350257.rc1809332641@nixpkgs.nixlore.dev>
In-Reply-To: <350257.r2383061917@nixpkgs.nixlore.dev>
References: <350257@nixpkgs.nixlore.dev> <350257.r2383061917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350257#discussion_r1809332641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server-bin/package.nix b/pkgs/by-name/an/angular-language-server-bin/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ];
> +
> +  buildInputs = [ nodejs ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 server/bin/ngserver $out/bin/ngserver
> +    install -Dm755 server/index.js $out/index.js

Can we place those not at /?
