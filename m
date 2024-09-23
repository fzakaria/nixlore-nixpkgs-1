From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: init at 0.14.2-Beta
Date: Mon, 23 Sep 2024 18:56:52 +0000
Message-ID: <344015.rc1771935758@nixpkgs.nixlore.dev>
In-Reply-To: <344015.rc1771922658@nixpkgs.nixlore.dev>
References: <344015@nixpkgs.nixlore.dev> <344015.rc1771922658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344015#discussion_r1771935758
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/Applications
> +    mv ${appName} $out/Applications
> +    cp -R bin $out
> +    mkdir -p $out/share
> +    cp -R shell-completion $out/share
> +    cp -R manpage $out/share/man
> +  '';

Some of them like bin yes, tho man pages and shell autocomplete no bc their name is not the one expected

I could modify the src so they are automatically detected
