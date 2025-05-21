From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf4llm: init at 0.0.17
Date: Wed, 21 May 2025 01:40:55 +0000
Message-ID: <409244.rc2099136964@nixpkgs.nixlore.dev>
In-Reply-To: <409244.rc2099111258@nixpkgs.nixlore.dev>
References: <409244@nixpkgs.nixlore.dev> <409244.rc2099111258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409244#discussion_r2099136964
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf4llm/default.nix b/pkgs/development/python-modules/pymupdf4llm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pymupdf4llm";
> +  version = "0.0.24";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-VqkQD5IOpeAtLu40+aorb3yO19yfpTX8kjakfjhmMqs=";
> +  };

fixed to use fetchFromGitHub, and added sourceRoot.
