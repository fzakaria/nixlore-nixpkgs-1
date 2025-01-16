From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: init at 0.9.7
Date: Thu, 16 Jan 2025 12:00:53 +0000
Message-ID: <372249.rc1918329593@nixpkgs.nixlore.dev>
In-Reply-To: <372249.patch.d7e055443e78@nixpkgs.nixlore.dev>
References: <372249@nixpkgs.nixlore.dev> <372249.patch.d7e055443e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372249#discussion_r1918329593
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    webkitgtk_4_1
> +    gtk3
> +    librsvg
> +    libappindicator

I can see no indicator. Does it have this function?
