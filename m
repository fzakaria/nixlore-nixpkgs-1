From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Sat, 31 Aug 2024 23:34:59 +0000
Message-ID: <338470.rc1739934210@nixpkgs.nixlore.dev>
In-Reply-To: <338470.patch.0ffaf9bfca26@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev> <338470.patch.0ffaf9bfca26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#discussion_r1739934210
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    ls -al cef/dist/**
> +  '';
> +
> +  preBuild = ''
> +    addAutoPatchelfSearchPath ${libGL}/lib
> +  '';
> +
> +  enableParallelBuilding = true;

Parallel building is enabled by default
