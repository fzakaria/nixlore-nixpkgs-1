From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-nord: init at unstable-2021-07-27, fcitx5-material-color: init at 0.2.1
Date: Wed, 25 Oct 2023 17:29:33 +0000
Message-ID: <263319.rc1372100169@nixpkgs.nixlore.dev>
In-Reply-To: <263319.patch.8a9d735e425f@nixpkgs.nixlore.dev>
References: <263319@nixpkgs.nixlore.dev> <263319.patch.8a9d735e425f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263319#discussion_r1372100169
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-material-color/package.nix b/pkgs/by-name/fc/fcitx5-material-color/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +      sed -i "s/^Name=.*/Name=$_variant_name/" $out/share/fcitx5/themes/$_variant_name/theme.conf
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fcitx5 themes based on Material color";
> +    homepage = "https://github.com/hosxy/Fcitx5-Material-Color";
> +    license = licenses.apsl20;

`apsl20` is the Apple Public Source License 2.0, not the Apache one

```suggestion
    license = licenses.asl20;
```
