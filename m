From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-play-none: init at 0-unstable-2022-12-15
Date: Mon, 01 Jul 2024 22:36:41 +0000
Message-ID: <314116.rc1661603469@nixpkgs.nixlore.dev>
In-Reply-To: <314116.patch.0f463229ec19@nixpkgs.nixlore.dev>
References: <314116@nixpkgs.nixlore.dev> <314116.patch.0f463229ec19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314116#discussion_r1661603469
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-play-none/package.nix b/pkgs/by-name/st/steam-play-none/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    echo "${finalAttrs.name} should not be installed into environments. Please use programs.steam.extraCompatPackages instead." > $out
> +
> +    install -Dt $steamcompattool compatibilitytool.vdf toolmanifest.vdf
> +    install -Dt $steamcompattool -m755 launch.sh
> +
> +    runHook postInstall
> +
> +  '';

```suggestion
  '';
```
