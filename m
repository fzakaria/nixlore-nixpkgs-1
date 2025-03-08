From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] sfml: 2.5.1 -> 3.0.0
Date: Sat, 08 Mar 2025 18:14:19 +0000
Message-ID: <387764.rc1986127930@nixpkgs.nixlore.dev>
In-Reply-To: <387764.rc1986126204@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev> <387764.rc1986126204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764#discussion_r1986127930
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nocturne/default.nix b/pkgs/development/python-modules/nocturne/default.nix
> @@ -1,27 +1,28 @@
> [...]
> +  pyvirtualdisplay,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "nocturne";
> -  version = "unstable-2022-10-15";
> -  format = "setuptools";
> +  version = "0-unstable-2024-06-19";

In `Versioning` section:
https://github.com/NixOS/nixpkgs/blob/c1ee2620296430ac1e3ee72583ad0191463a9d60/pkgs/README.md?plain=1#L385
