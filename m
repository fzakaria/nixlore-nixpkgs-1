From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyssa: init at 0-unstable-2024-06-01
Date: Fri, 07 Jun 2024 03:09:15 +0000
Message-ID: <317793.rc1630577400@nixpkgs.nixlore.dev>
In-Reply-To: <317793.rc1630108205@nixpkgs.nixlore.dev>
References: <317793@nixpkgs.nixlore.dev> <317793.rc1630108205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317793#discussion_r1630577400
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lyssa/package.nix b/pkgs/by-name/ly/lyssa/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/{applications,icons}}
> +
> +    cp bin/lyssa $out/bin/lyssa
> +    cp Lyssa.desktop $out/share/applications
> +    cp -r logo $out/share/icons/lyssa

I didn't know I could do that, I'll get that done
