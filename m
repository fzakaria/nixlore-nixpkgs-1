From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Fri, 07 Feb 2025 23:15:55 +0000
Message-ID: <378389.rc1947309908@nixpkgs.nixlore.dev>
In-Reply-To: <378389.patch.62e477981263@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.patch.62e477981263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r1947309908
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "logica";
> +  version = "1.3.14159265358";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-BC3pjy5jde/2MWvR2oMbli0C4GssV7hdIQ82Hpc2RAM=";
> +  };

add space and fetchFromGitHub is preferred
