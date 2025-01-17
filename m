From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.podgen: init at 1.1.0
Date: Fri, 17 Jan 2025 14:14:14 +0000
Message-ID: <371959.rc1920255080@nixpkgs.nixlore.dev>
In-Reply-To: <371959.rc1917844661@nixpkgs.nixlore.dev>
References: <371959@nixpkgs.nixlore.dev> <371959.rc1917844661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371959#discussion_r1920255080
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/podgen/default.nix b/pkgs/development/python-modules/podgen/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  tinytag,
> +  requests,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "podgen";
> +  version = "1.1.0";
> +  format = "setuptools";

Hm. Weird. Good to know. Thank you.
