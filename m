From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-heatclient: 3.3.0 -> 3.4.0
Date: Thu, 11 Jan 2024 08:12:35 +0000
Message-ID: <280201.rc1448457720@nixpkgs.nixlore.dev>
In-Reply-To: <280201.patch.b205ba293316@nixpkgs.nixlore.dev>
References: <280201@nixpkgs.nixlore.dev> <280201.patch.b205ba293316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280201#discussion_r1448457720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
> @@ -22,14 +22,14 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-opBb9Zf60kgMtBNis2c+22VGS7psFEDPYvlz7WyKIHs=";
> +    hash = "sha256-ggfhDJW2qn0o4Wi5cdPsEpoHb9miZbr4Ba8mgLkStvI=";
>    };
>  
>    propagatedBuildInputs = [

Babel is no longer required
