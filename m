From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.python-{watcherclient,zaqarclient,zunclient}: init
Date: Fri, 13 Sep 2024 00:50:47 +0000
Message-ID: <331610.rc1757851488@nixpkgs.nixlore.dev>
In-Reply-To: <331610.patch.d9ebc910b23a@nixpkgs.nixlore.dev>
References: <331610@nixpkgs.nixlore.dev> <331610.patch.d9ebc910b23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331610#discussion_r1757851488
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22925,6 +22925,8 @@ with pkgs;
>    mistralclient = with python311Packages; toPythonApplication python-mistralclient;
>    swiftclient = with python311Packages; toPythonApplication python-swiftclient;
>    troveclient = with python311Packages; toPythonApplication python-troveclient;
> +  watcherclient = with python311Packages; toPythonApplication python-watcherclient;
> +  zunclient = with python311Packages; toPythonApplication python-zunclient;

Don't we need to add `zaqarclient` here?
