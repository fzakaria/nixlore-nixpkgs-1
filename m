From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blheli-cohfigurator: init at 1.2.0
Date: Sun, 12 May 2024 20:50:50 +0000
Message-ID: <310820.rc1597711924@nixpkgs.nixlore.dev>
In-Reply-To: <310820.patch.11f6bc1128c3@nixpkgs.nixlore.dev>
References: <310820@nixpkgs.nixlore.dev> <310820.patch.11f6bc1128c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310820#discussion_r1597711924
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blheli-configurator/package.nix b/pkgs/by-name/bl/blheli-configurator/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    longDescription = ''
> +      An application for BLHeli firmware flashing and configuration.
> +    '';
> +    homepage = "https://github.com/blheli-configurator/blheli-configurator";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ilya-epifanov ];
> +    platforms = platforms.linux;

`src` URL suggests that binaries are for a single architetcutre.

```suggestion
    platforms = [ "x86_64-linux" ];
```
