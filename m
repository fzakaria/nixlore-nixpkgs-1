From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menulibre: init at 2.2.3
Date: Mon, 05 Feb 2024 08:59:36 +0000
Message-ID: <264513.rc1477855024@nixpkgs.nixlore.dev>
In-Reply-To: <264513.patch.0fb4434d0e90@nixpkgs.nixlore.dev>
References: <264513@nixpkgs.nixlore.dev> <264513.patch.0fb4434d0e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264513#discussion_r1477855024
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/menulibre/package.nix b/pkgs/by-name/me/menulibre/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  '';
> +
> +  preBuild = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  postFixup = ''
> +    sed -i "/Exec=/c\Exec=$out/bin/menulibre" \

same here
