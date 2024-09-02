From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.dmt-core: init at 2.1.0
Date: Mon, 02 Sep 2024 21:48:27 +0000
Message-ID: <336002.rc1741260051@nixpkgs.nixlore.dev>
In-Reply-To: <336002.rc1727088260@nixpkgs.nixlore.dev>
References: <336002@nixpkgs.nixlore.dev> <336002.rc1727088260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336002#discussion_r1741260051
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "DMT.core"
> +    "reprint"
> +    "verilogae"
> +  ];
> +
> +  LD_LIBRARY_PATH = "${stdenv.cc.cc.lib}/lib/";

we cannot :)
