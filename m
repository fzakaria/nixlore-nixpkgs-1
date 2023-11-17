From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-ldap: 3.4.3 -> 3.4.4
Date: Fri, 17 Nov 2023 23:42:27 +0000
Message-ID: <268179.rc1397995571@nixpkgs.nixlore.dev>
In-Reply-To: <268179.rc1397992757@nixpkgs.nixlore.dev>
References: <268179@nixpkgs.nixlore.dev> <268179.rc1397992757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268179#discussion_r1397995571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
> @@ -53,7 +67,9 @@ buildPythonPackage rec {
> [...]
>  
>    meta = with lib; {
> +    changelog = "https://github.com/python-ldap/python-ldap/releases/tag/python-ldap-${version}";
>      description = "Python modules for implementing LDAP clients";
> +    downloadPage = "https://github.com/python-ldap/python-ldap";
>      homepage = "https://www.python-ldap.org/";
>      license = licenses.psfl;
>    };

I'm basically the fallback maintainer for all python packages anyway, so it wouldn't change anything. I don't have any special interest in this package.
