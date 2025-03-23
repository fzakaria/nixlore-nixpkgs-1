From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.cppyy: init at 3.5.0
Date: Sun, 23 Mar 2025 23:31:57 +0000
Message-ID: <377524.rc2009293114@nixpkgs.nixlore.dev>
In-Reply-To: <377524.rc1997732689@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev> <377524.rc1997732689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524#discussion_r2009293114
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppyy/default.nix b/pkgs/development/python-modules/cppyy/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  pname = "cppyy";
> +  version = "3.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "wlav";
> +    repo = pname;

I'll do this, but I guess the only thing it protects against is a change of the pname?
