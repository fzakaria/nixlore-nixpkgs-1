From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Wed, 10 Jan 2024 08:07:19 +0000
Message-ID: <279879.rc1447015400@nixpkgs.nixlore.dev>
In-Reply-To: <279879.rc1446834566@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev> <279879.rc1446834566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#discussion_r1447015400
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonform/default.nix b/pkgs/development/python-modules/jsonform/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pname = "JsonForm";
> +    hash = "sha256-cfi3ohU44wyphLad3gTwKYDNbNwhg6GKp8oC2VCZiOY=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace jsonform/__init__.py \
> +      --replace "from jsonform import JsonForm" "from .jsonform import JsonForm"
> +  '';

Done.
