From: "sascha8a" <sascha8a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: init at 2.37.0
Date: Thu, 19 Jun 2025 12:05:45 +0000
Message-ID: <417985.rc2156852662@nixpkgs.nixlore.dev>
In-Reply-To: <417985.rc2156782110@nixpkgs.nixlore.dev>
References: <417985@nixpkgs.nixlore.dev> <417985.rc2156782110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417985#discussion_r2156852662
X-GitHub-Login: sascha8a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/{bin,opt,share}
> +
> +    cp -r opt/Foxglove $out/opt/
> +    cp -r usr/share/icons $out/share/
> +    cp -r usr/share/mime $out/share/
> +
> +    ln -s "$out/opt/Foxglove/foxglove-studio" $out/bin/foxglove-studio

Yes. It contains libs and resources (translations, ...) required.
