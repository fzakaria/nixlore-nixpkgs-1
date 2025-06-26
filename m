From: "RajwolChapagain" <RajwolChapagain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.google-adk: init at 1.4.2
Date: Thu, 26 Jun 2025 12:07:00 +0000
Message-ID: <419611.rc2168909824@nixpkgs.nixlore.dev>
In-Reply-To: <419611.rc2165926847@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev> <419611.rc2165926847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611#discussion_r2168909824
X-GitHub-Login: RajwolChapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-adk/default.nix b/pkgs/development/python-modules/google-adk/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "google-adk";
> +  version = "1.4.2";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";

Moin. Thank you for the prompt review! The suggested change is reasonable. Thanks.
