From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latex2mathml: 3.77.0 -> 3.78.0
Date: Sun, 04 May 2025 20:13:04 +0000
Message-ID: <404174.rc2072701443@nixpkgs.nixlore.dev>
In-Reply-To: <404174.patch.e027725c67df@nixpkgs.nixlore.dev>
References: <404174@nixpkgs.nixlore.dev> <404174.patch.e027725c67df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404174#discussion_r2072701443
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/latex2mathml/default.nix b/pkgs/development/python-modules/latex2mathml/default.nix
> @@ -11,16 +11,16 @@
>  
>  buildPythonPackage rec {
>    pname = "latex2mathml";
> -  version = "3.77.0";
> +  version = "3.78.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

Minimum Python version has been raised to 3.9.
