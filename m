From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-nord: init at unstable-2021-07-27, fcitx5-material-color: init at 0.2.1
Date: Thu, 26 Oct 2023 02:15:33 +0000
Message-ID: <263319.rc1372495595@nixpkgs.nixlore.dev>
In-Reply-To: <263319.patch.29e19d0aba1f@nixpkgs.nixlore.dev>
References: <263319@nixpkgs.nixlore.dev> <263319.patch.29e19d0aba1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263319#discussion_r1372495595
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-nord/package.nix b/pkgs/by-name/fc/fcitx5-nord/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +  
> +    mkdir -pv $out/share/fcitx5/themes/
> +    cp -rv Nord* $out/share/fcitx5/themes/
> +

eval seems to complain about this whitespace

```suggestion

    mkdir -pv $out/share/fcitx5/themes/
    cp -rv Nord* $out/share/fcitx5/themes/

```
