From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fum: init at 0.4.3
Date: Mon, 20 Jan 2025 16:07:05 +0000
Message-ID: <375329.rc1922617585@nixpkgs.nixlore.dev>
In-Reply-To: <375329.patch.036dea4e0d50@nixpkgs.nixlore.dev>
References: <375329@nixpkgs.nixlore.dev> <375329.patch.036dea4e0d50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375329#discussion_r1922617585
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fum/package.nix b/pkgs/by-name/fu/fum/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    openssl
> +    dbus
> +    libgcc
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {

fixed, can you check if it's okay? and if is possible, explain to me why it is better without `with lib;`?
