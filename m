From: "peret" <peret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: init at 1.2.16
Date: Sat, 08 Feb 2025 07:09:51 +0000
Message-ID: <378952.rc1947499954@nixpkgs.nixlore.dev>
In-Reply-To: <378952.rc1947297049@nixpkgs.nixlore.dev>
References: <378952@nixpkgs.nixlore.dev> <378952.rc1947297049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378952#discussion_r1947499954
X-GitHub-Login: peret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    nss
> +    nspr
> +    dbus
> +    expat
> +    stdenv.cc.cc
> +  ];
> +in
> +stdenv.mkDerivation rec {

Thanks for the hint :+1: Done.
