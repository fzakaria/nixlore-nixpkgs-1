From: "cipher-clone" <cipher-clone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Thu, 28 Nov 2024 09:23:30 +0000
Message-ID: <338373.rc1861805535@nixpkgs.nixlore.dev>
In-Reply-To: <338373.rc1836638836@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.rc1836638836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1861805535
X-GitHub-Login: cipher-clone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    ++ [ pykeepass-cache ];
> +
> +  checkPhase = ''
> +    ${python3}/bin/python test/tests.py
> +  '';
> +
> +  meta = {
> +    description = "A secure hole for your passwords (KeePass CLI)";

Dropped the A. 739b5e7396157308254f6f7680b755744bd9867e
