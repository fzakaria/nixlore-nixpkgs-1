From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Mon, 01 Jan 2024 16:57:30 +0000
Message-ID: <276997.rc1439058860@nixpkgs.nixlore.dev>
In-Reply-To: <276997.rc1439057911@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.rc1439057911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1439058860
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      cp maltego_*_$size\x$size\x32.png $out/share/icons/hicolor/$size\x$size/apps/maltego.png
> +    done
> +
> +    rm -r *.png
> +
> +    cp -aR . "$out/share/maltego/"
> +
> +    makeWrapper $out/share/maltego/bin/maltego $out/bin/${finalAttrs.meta.mainProgram} \

It was discussed here https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438865979
