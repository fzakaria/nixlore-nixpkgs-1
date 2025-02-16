From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.1.12
Date: Sun, 16 Feb 2025 21:57:20 +0000
Message-ID: <357554.rc1957423761@nixpkgs.nixlore.dev>
In-Reply-To: <357554.patch.eb81f677c796@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev> <357554.patch.eb81f677c796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554#discussion_r1957423761
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mawk/default.nix b/pkgs/development/python-modules/mawk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "mawk";
> +  version = "0.1.4";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-ThFbL36ul0Br8jYLr7oi7+4D0p/ymENqadtQaxU10vE=";
> +  };

fetchFromGitHub or gitlab or wherever is preferred if at all possible
