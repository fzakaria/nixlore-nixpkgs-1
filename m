From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wokkel: init at 18.0.0
Date: Sat, 31 May 2025 00:52:37 +0000
Message-ID: <412509.rc2116934683@nixpkgs.nixlore.dev>
In-Reply-To: <412509.rc2116882723@nixpkgs.nixlore.dev>
References: <412509@nixpkgs.nixlore.dev> <412509.rc2116882723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412509#discussion_r2116934683
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wokkel/default.nix b/pkgs/development/python-modules/wokkel/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace wokkel/muc.py \
> +      --replace-fail "twisted.python.constants" "constantly"
> +  '';
> +
> +  nativeBuildInputs = [ setuptools ];

oh right, sorry, missed that. Thanks.
