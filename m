From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Sun, 18 May 2025 14:15:39 +0000
Message-ID: <408290.rc2094538532@nixpkgs.nixlore.dev>
In-Reply-To: <408290.rc2094457612@nixpkgs.nixlore.dev>
References: <408290@nixpkgs.nixlore.dev> <408290.rc2094457612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408290#discussion_r2094538532
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdlog/package.nix b/pkgs/by-name/ne/nerdlog/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    HOME=1
> +    $out/bin/nerdlog --version | grep "${finalAttrs.version}"
> +    runHook postInstallCheck
> +  '';

If you don't mind waiting for it, it's fine for me.
