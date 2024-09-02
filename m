From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.dmt-core: init at 2.1.0
Date: Mon, 02 Sep 2024 21:29:00 +0000
Message-ID: <336002.rc1741254457@nixpkgs.nixlore.dev>
In-Reply-To: <336002.rc1727087915@nixpkgs.nixlore.dev>
References: <336002@nixpkgs.nixlore.dev> <336002.rc1727087915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336002#discussion_r1741254457
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reprint/default.nix b/pkgs/development/python-modules/reprint/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Yinzo";
> +    repo = "reprint";
> +    rev = "${version}";
> +    hash = "sha256-99FC12LcvvRRwNAxDSvWo9vRYmieL0JHSaCJqO/UGEs=";
> +  };
> +  doCheck = false; # Disable tests due to unnecessary dependency on backports.shutil_get_terminal_size

There are actually no tests so I will skip the test phase.

Please see https://github.com/NixOS/nixpkgs/pull/336002/commits/0c6bf7706940dc71132e4100f8c7bec82e6915bf#diff-8e1773a16fbd35966e80b8e686871494fd611e79bffe30d7b22cd74571377df6R30
