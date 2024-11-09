From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.23.2 -> 1.24.0
Date: Sat, 09 Nov 2024 12:42:12 +0000
Message-ID: <354635.rc1835353608@nixpkgs.nixlore.dev>
In-Reply-To: <354635.patch.29c88a0ce64f@nixpkgs.nixlore.dev>
References: <354635@nixpkgs.nixlore.dev> <354635.patch.29c88a0ce64f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354635#discussion_r1835353608
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpgme/default.nix b/pkgs/development/python-modules/gpgme/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    swig
> +  ];
> +
> +  buildInputs = [
> +    gpgme
> +  ];
> +
> +  pythonImportsCheck = [ "gpg" ];

:+1: that would have saved me in #354166   :)
