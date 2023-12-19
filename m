From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Tue, 19 Dec 2023 16:47:38 +0000
Message-ID: <271427.rc1431683638@nixpkgs.nixlore.dev>
In-Reply-To: <271427.rc1414638280@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.rc1414638280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1431683638
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D -m 0750 check_mk_agent -t $out/bin/
> +
> +    runHook postInstall
> +  '';
> +

@pbsds , done. Please re-review.
