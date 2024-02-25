From: "sascha8a" <sascha8a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptouch-driver: init at 1.7.0
Date: Sun, 25 Feb 2024 17:39:56 +0000
Message-ID: <289111.rc1501865390@nixpkgs.nixlore.dev>
In-Reply-To: <289111.rc1501862791@nixpkgs.nixlore.dev>
References: <289111@nixpkgs.nixlore.dev> <289111.rc1501862791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289111#discussion_r1501865390
X-GitHub-Login: sascha8a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptouch-driver/package.nix b/pkgs/by-name/pt/ptouch-driver/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      hash = "sha256-y5bHKFeRXx8Wdl1++l4QNGgiY41LY5uzrRdOlaZyF9I=";
> +    })
> +  ];
> +
> +  buildInputs = [ cups cups-filters ghostscript libpng libxml2 ];
> +  nativeBuildInputs = [
> +    autoconf
> +    automake

Done.
