From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Tue, 19 Mar 2024 13:47:32 +0000
Message-ID: <295432.rc1530405269@nixpkgs.nixlore.dev>
In-Reply-To: <295432.rc1529287870@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.rc1529287870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1530405269
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-PtscKsQwW1uBu0OfVHi7/d9JujGx12nZT+W3uMPQQWc=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/
> +    cp -r $src/* $out/

I guess I added it properly, but I am not perfectly sure whether it did the job. Please check whether the current state is satisfying :)
