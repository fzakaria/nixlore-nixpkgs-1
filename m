From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ipydatagrid: init
Date: Thu, 24 Apr 2025 15:31:53 +0000
Message-ID: <401469.rc2058732813@nixpkgs.nixlore.dev>
In-Reply-To: <401469.patch.94bd5a401886@nixpkgs.nixlore.dev>
References: <401469@nixpkgs.nixlore.dev> <401469.patch.94bd5a401886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401469#discussion_r2058732813
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py2vega/default.nix b/pkgs/development/python-modules/py2vega/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "py2vega";
> +    tag = version;
> +    hash = "sha256-M6vrObEj4cB53nvEi1oQdVWABlqGwG3xc2unY44Yhuc=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail "gast>=0.4.0,<0.5" "gast"

It does, but there's too many examples not using it :laughing: Updated.
