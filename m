From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nlpo3: init at 1.3.0
Date: Mon, 26 Aug 2024 14:42:45 +0000
Message-ID: <318279.rc1731357351@nixpkgs.nixlore.dev>
In-Reply-To: <318279.rc1725159107@nixpkgs.nixlore.dev>
References: <318279@nixpkgs.nixlore.dev> <318279.rc1725159107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318279#discussion_r1731357351
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nlpo3/default.nix b/pkgs/development/python-modules/nlpo3/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nlpo3";
> +  version = "1.3.0";
> +  pyproject = true;
> +
> +  disabled = pythonAtLeast "3.12";

> Why disable python3.12?

because build failing on python 3.12... 
https://dpaste.org/TYauH
