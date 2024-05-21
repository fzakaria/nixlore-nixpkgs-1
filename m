From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rio-tiler: init at 6.6.1
Date: Tue, 21 May 2024 12:10:27 +0000
Message-ID: <312708.rc1608218288@nixpkgs.nixlore.dev>
In-Reply-To: <312708.patch.55f6adc1b162@nixpkgs.nixlore.dev>
References: <312708@nixpkgs.nixlore.dev> <312708.patch.55f6adc1b162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312708#discussion_r1608218288
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rioxarray/default.nix b/pkgs/development/python-modules/rioxarray/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    rev = version;
> +    hash = "sha256-bumFZQktgUqo2lyoLtDXkh6Vv5oS/wobqYpvNYy7La0=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  propagatedBuildInputs = [
> +    packaging

Please reorder this list alphabetically. Thanks.
