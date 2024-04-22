From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eepers: init at 1.3
Date: Mon, 22 Apr 2024 21:41:19 +0000
Message-ID: <304221.rc1575387693@nixpkgs.nixlore.dev>
In-Reply-To: <304221.rc1574954608@nixpkgs.nixlore.dev>
References: <304221@nixpkgs.nixlore.dev> <304221.rc1574954608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304221#discussion_r1575387693
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ee/eepers/package.nix b/pkgs/by-name/ee/eepers/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mv ./eepers-linux $out/bin/eepers

Sure ! What is the reason though ? (I'm curious).
