From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-ldap: init at 2.1.1-unstable 2023-11-28
Date: Wed, 05 Feb 2025 02:58:05 +0000
Message-ID: <379434.rc1942180560@nixpkgs.nixlore.dev>
In-Reply-To: <379434.patch.24979e200c5d@nixpkgs.nixlore.dev>
References: <379434@nixpkgs.nixlore.dev> <379434.patch.24979e200c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379434#discussion_r1942180560
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "2.1.1";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-UhMWCwtXQTLg/rGYm9pvWy8BXo6fR24ZgyTmoJG6nrg=";
> +  };

please use fetchFromGitHub or GitLab or wherever the source code it. It is preferred now.
