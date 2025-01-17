From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.podgen: init at 1.1.0
Date: Fri, 17 Jan 2025 14:03:32 +0000
Message-ID: <371959.rc1920238346@nixpkgs.nixlore.dev>
In-Reply-To: <371959.rc1917844661@nixpkgs.nixlore.dev>
References: <371959@nixpkgs.nixlore.dev> <371959.rc1917844661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371959#discussion_r1920238346
X-GitHub-Login: GaetanLepage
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

Yes, but you should still set this and then add 
```nix
build-system = [
  setuptools
];
```
I completely agree, it's not obvious.
