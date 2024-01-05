From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc-menu-generator: init at unstable-2023-10-31
Date: Fri, 05 Jan 2024 18:12:41 +0000
Message-ID: <278491.rc1443208827@nixpkgs.nixlore.dev>
In-Reply-To: <278491.rc1443004328@nixpkgs.nixlore.dev>
References: <278491@nixpkgs.nixlore.dev> <278491.rc1443004328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278491#discussion_r1443208827
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labwc-menu-generator/package.nix b/pkgs/by-name/la/labwc-menu-generator/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -a labwc-menu-generator $out/bin
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };

Done.
