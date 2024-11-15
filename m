From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Fri, 15 Nov 2024 16:23:45 +0000
Message-ID: <349714.rc1844133111@nixpkgs.nixlore.dev>
In-Reply-To: <349714.rc1844089016@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev> <349714.rc1844089016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#discussion_r1844133111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
> @@ -1,25 +1,58 @@
> [...]
> -     beautifulsoup4 keyring requests-kerberos lxml dbus-python python-dateutil pysocks ];
> +  buildInputs = [
> +    qt6.qtmultimedia
> +    qt6.qtbase
> +    qt6.qtsvg
> +  ];
> +
> +  # Correction : buildSystem -> nativeBuildInputs

We are only using build-system when pyproject is set to true
