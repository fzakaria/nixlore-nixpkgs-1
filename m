From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonocc-core: fix build
Date: Sun, 19 May 2024 21:47:32 +0000
Message-ID: <312962.rc1606107975@nixpkgs.nixlore.dev>
In-Reply-To: <312962@nixpkgs.nixlore.dev>
References: <312962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312962#discussion_r1606107975
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
> @@ -12,11 +12,14 @@
>  , libXext
>  , libXi
>  , libXmu
> -, opencascade-occt
> +, opencascade-occt_7_6

should such overrides be done in python-packages.nix ?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults

> would change the .override interface
