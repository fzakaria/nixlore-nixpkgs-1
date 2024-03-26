From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spylls: init at 0.1.5
Date: Tue, 26 Mar 2024 12:49:11 +0000
Message-ID: <295371.rc1539161685@nixpkgs.nixlore.dev>
In-Reply-To: <295371.rc1538623006@nixpkgs.nixlore.dev>
References: <295371@nixpkgs.nixlore.dev> <295371.rc1538623006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295371#discussion_r1539161685
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spylls/default.nix b/pkgs/development/python-modules/spylls/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-cEWJLcvTJNNoX2nFp2AGPnj7g5kTckzhgHfPCgyT8iA=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +    --replace poetry.masonry.api poetry.core.masonry.api \
> +    --replace "poetry>=" "poetry-core>="

Done
https://github.com/zverok/spylls/pull/27
