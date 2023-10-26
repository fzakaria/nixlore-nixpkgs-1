From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-nord: init at unstable-2021-07-27, fcitx5-material-color: init at 0.2.1
Date: Thu, 26 Oct 2023 02:12:21 +0000
Message-ID: <263319.rc1372494060@nixpkgs.nixlore.dev>
In-Reply-To: <263319.rc1372106425@nixpkgs.nixlore.dev>
References: <263319@nixpkgs.nixlore.dev> <263319.rc1372106425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263319#discussion_r1372494060
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-material-color/package.nix b/pkgs/by-name/fc/fcitx5-material-color/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +      _variant_name=Material-Color-$_variant
> +      install -dm755 $_variant_name $out/share/fcitx5/themes/$_variant_name
> +      ln -sv ../../../$pname/arrow.png $out/share/fcitx5/themes/$_variant_name/
> +      ln -sv ../../../$pname/radio.png $out/share/fcitx5/themes/$_variant_name/
> +      install -Dm644 theme-$_variant.conf $out/share/fcitx5/themes/$_variant_name/theme.conf
> +      sed -i "s/^Name=.*/Name=$_variant_name/" $out/share/fcitx5/themes/$_variant_name/theme.conf
> +    done
> +  '';

![Screenshot 2023-10-26 10-10-22](https://github.com/NixOS/nixpkgs/assets/23723294/53023dea-2512-4205-95ce-d6fa177b68b9)

「Stuff around into each separate directory」works on my computer, could we mark the checkbox?
