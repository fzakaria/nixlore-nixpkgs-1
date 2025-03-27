From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cadwyn: init at 5.4.4
Date: Thu, 27 Mar 2025 09:38:22 +0000
Message-ID: <393351.rc2016074480@nixpkgs.nixlore.dev>
In-Reply-To: <393351.rc2015016376@nixpkgs.nixlore.dev>
References: <393351@nixpkgs.nixlore.dev> <393351.rc2015016376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393351#discussion_r2016074480
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadwyn/default.nix b/pkgs/development/python-modules/cadwyn/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "cadwyn";
> +  version = "5.1.3";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.9";

Definitely not necessary
