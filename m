From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] med: init at 3.10.1
Date: Mon, 12 Feb 2024 15:14:51 +0000
Message-ID: <279618.rc1486325701@nixpkgs.nixlore.dev>
In-Reply-To: <279618.rc1486144318@nixpkgs.nixlore.dev>
References: <279618@nixpkgs.nixlore.dev> <279618.rc1486144318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279618#discussion_r1486325701
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/med/package.nix b/pkgs/by-name/me/med/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "allencch";
> +    repo = "med";
> +    rev = version;
> +    sha256 = "sha256-m2lVRSNaklB0Xfqgtyc0lNWXfTD8wTWsE06eGv4FOBE=";
> +  };
> +
> +  nativeBuildInputs = [ qt6.wrapQtAppsHook cmake pkg-config ];
> +  buildInputs = [ qt6.qtbase qt6.qttools jsoncpp readline ];

Thanks for the review, I added qtwayland to the buildInputs.
