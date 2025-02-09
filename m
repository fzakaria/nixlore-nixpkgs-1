From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-ldap: init at 2.1.1-unstable 2023-11-28
Date: Sun, 09 Feb 2025 13:37:11 +0000
Message-ID: <379434.rc1948108280@nixpkgs.nixlore.dev>
In-Reply-To: <379434.patch.24979e200c5d@nixpkgs.nixlore.dev>
References: <379434@nixpkgs.nixlore.dev> <379434.patch.24979e200c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379434#discussion_r1948108280
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    devpi-server
> +    pyyaml
> +    ldap3
> +  ];
> +
> +  pythonImportsCheck = [ "devpi_ldap" ];
> +
> +  meta = with lib; {

Remove with lib;
