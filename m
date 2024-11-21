From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shntool: 3.0.10 -> 3.0.10+git20130108.4ca41f4-1
Date: Thu, 21 Nov 2024 16:45:18 +0000
Message-ID: <357635.rc1852499459@nixpkgs.nixlore.dev>
In-Reply-To: <357635.patch.dc5239bd1caf@nixpkgs.nixlore.dev>
References: <357635@nixpkgs.nixlore.dev> <357635.patch.dc5239bd1caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357635#discussion_r1852499459
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shntool/package.nix b/pkgs/by-name/sh/shntool/package.nix
> @@ -1,19 +1,27 @@
> [...]
> +    repo = "shntool";
> +    rev = "debian/${version}";
> +    sha256 = "sha256-Qn4LwVx34EhypiZDIxuveNhePigkuiICn1nBukoQf5Y=";
>    };
>  
>    buildInputs = [ flac ];
>  
> +  #patches = map fetchurl (import ./debian-patches.nix);

nit: this can go away
