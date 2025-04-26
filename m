From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sat, 26 Apr 2025 14:54:16 +0000
Message-ID: <400088.rc2061387365@nixpkgs.nixlore.dev>
In-Reply-To: <400088.patch.1927f4bc63aa@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.patch.1927f4bc63aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2061387365
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cusfpredict/default.nix b/pkgs/development/python-modules/cusfpredict/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pythonOlder,
> +}:
> +buildPythonPackage rec {
> +  pname = "cusfpredict";
> +  version = "0.2.1";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.6";

Remove this line
