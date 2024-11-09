From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.23.2 -> 1.24.0
Date: Sat, 09 Nov 2024 06:23:27 +0000
Message-ID: <354635.rc1835288495@nixpkgs.nixlore.dev>
In-Reply-To: <354635.rc1835178205@nixpkgs.nixlore.dev>
References: <354635@nixpkgs.nixlore.dev> <354635.rc1835178205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354635#discussion_r1835288495
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpgme/default.nix b/pkgs/development/python-modules/gpgme/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "gpg" ];
> +
> +  meta = {
> +    description = "Python bindings to the GPGME API of the GnuPG cryptography library";
> +    homepage = "https://dev.gnupg.org/source/gpgme/browse/master/lang/python/";
> +    inherit (gpgme.meta) changelog license maintainers;

It's because, not despite.
