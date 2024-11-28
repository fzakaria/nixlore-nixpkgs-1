From: "cipher-clone" <cipher-clone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Thu, 28 Nov 2024 06:12:01 +0000
Message-ID: <338373.rc1861556852@nixpkgs.nixlore.dev>
In-Reply-To: <338373.rc1836638836@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.rc1836638836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1861556852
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

I went by the description provided by the official repo (https://github.com/Evidlo/passhole). Just copied their "About" section.
