From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mvt: init at 2.5.4
Date: Tue, 29 Oct 2024 15:30:46 +0000
Message-ID: <350078.rc1821060666@nixpkgs.nixlore.dev>
In-Reply-To: <350078@nixpkgs.nixlore.dev>
References: <350078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350078#discussion_r1821060666
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/NSKeyedUnArchiver/default.nix b/pkgs/development/python-modules/NSKeyedUnArchiver/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +  lib,
> +  pythonOlder,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "NSKeyedUnArchiver";

See https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines

```suggestion
  pname = "nskeyedunarchiver";
```
