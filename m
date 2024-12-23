From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.picos: fix build
Date: Mon, 23 Dec 2024 13:35:48 +0000
Message-ID: <365343.rc1895761410@nixpkgs.nixlore.dev>
In-Reply-To: <365343.rc1895189971@nixpkgs.nixlore.dev>
References: <365343@nixpkgs.nixlore.dev> <365343.rc1895189971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365343#discussion_r1895761410
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picos/default.nix b/pkgs/development/python-modules/picos/default.nix
> @@ -1,41 +1,52 @@
> [...]
> -    owner = "picos-api";
> -    repo = "picos";
> -    rev = "v${version}";
> -    sha256 = "1k65iq791k5r08gh2kc6iz0xw1wyzqik19j6iam8ip732r7jm607";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Zmtzhfeu0FURK7pCDJ7AsZc6ElZfrt73rVH3g8OkkCs=";
>    };

@SuperSandro2000 There is no tag 2.5.1 on upstream but it is on pypi.
