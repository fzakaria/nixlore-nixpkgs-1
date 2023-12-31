From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Sun, 31 Dec 2023 11:11:11 +0000
Message-ID: <276997.rc1438866076@nixpkgs.nixlore.dev>
In-Reply-To: <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438866076
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    icotool -x bin/maltego.ico
> +    for size in 16 32 48 256
> +    do
> +      mkdir -p $out/share/icons/hicolor/$size\x$size/apps
> +      cp maltego_*_$size\x$size\x32.png $out/share/icons/hicolor/$size\x$size/apps/maltego.png
> +    done
> +
> +    makeWrapper $out/share/maltego/bin/maltego $out/bin/${pname} \

same here is mainProgram instead of pname
