From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] extract_otp_secrets: init at 2.11.0 + dependencies
Date: Wed, 09 Jul 2025 17:27:54 +0000
Message-ID: <423777.rc2195593079@nixpkgs.nixlore.dev>
In-Reply-To: <423777.patch.46ee9c290deb@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev> <423777.patch.46ee9c290deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777#discussion_r2195593079
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quadrilateral-fitter/default.nix b/pkgs/development/python-modules/quadrilateral-fitter/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "1.12";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "quadrilateral_fitter";
> +    inherit version;
> +    hash = "sha256-NLFbBXxYz9fqYykiJ7FRPAsqZ0xj7XM5wkhHx4CsRlY=";
> +  };

a lil inconsistence: why do you fetch from Pypi here and below, but from Github for the main package?
