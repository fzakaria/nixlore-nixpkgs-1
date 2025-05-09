From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] scalar: init at 0.1.188
Date: Fri, 09 May 2025 01:40:02 +0000
Message-ID: <404242.rc2080744651@nixpkgs.nixlore.dev>
In-Reply-To: <404242.patch.2043e9516d1a@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev> <404242.patch.2043e9516d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242#discussion_r2080744651
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  '';
> +
> +  installPhase = ''    
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/${pname} $out/bin
> +
> +    cp -r opt/Scalar/* $out/lib/${pname}/

Just updated it, thank you.
