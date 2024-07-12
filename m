From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Fri, 12 Jul 2024 02:21:38 +0000
Message-ID: <326372.rc1675020786@nixpkgs.nixlore.dev>
In-Reply-To: <326372.rc1674761142@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.rc1674761142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1675020786
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    mktemp
> +    jre'
> +  ];
> +
> +  preCheck = ''
> +    export CHROMIUM_BIN_PATH=${lib.getExe chromium}
> +    export PDFTK_BIN_PATH=${lib.getExe pdftk}
> +    export QPDF_BIN_PATH=${lib.getExe qpdf}

Will leave this till the other one is merged.
