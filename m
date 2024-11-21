From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitimasu: init at 0-unstable-2023-10-24
Date: Thu, 21 Nov 2024 22:00:21 +0000
Message-ID: <357618.rc1852965689@nixpkgs.nixlore.dev>
In-Reply-To: <357618.patch.4b05e36cf3c3@nixpkgs.nixlore.dev>
References: <357618@nixpkgs.nixlore.dev> <357618.patch.4b05e36cf3c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357618#discussion_r1852965689
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitimasu/package.nix b/pkgs/by-name/mi/mitimasu/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Mitimasu webfont";
> +    homepage = "https://github.com/kemomimi-no-sato/mitimasu-webfont";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

I don't think fonts are specific to any platform...
```suggestion
    platforms = lib.platforms.all;
```
