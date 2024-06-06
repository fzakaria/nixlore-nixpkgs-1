From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] needle: init at 0.24.0
Date: Thu, 06 Jun 2024 05:46:40 +0000
Message-ID: <317561.rc1628807224@nixpkgs.nixlore.dev>
In-Reply-To: <317561.rc1628736740@nixpkgs.nixlore.dev>
References: <317561@nixpkgs.nixlore.dev> <317561.rc1628736740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317561#discussion_r1628807224
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/needle/package.nix b/pkgs/by-name/ne/needle/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  configurePhase = generated.configure;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    binPath="$(swiftpmBinPath)"
> +    mkdir -p $out/bin
> +    cp $binPath/needle $out/bin/

Fixed, thanks!
