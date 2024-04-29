From: "Alexis-Lapierre" <Alexis-Lapierre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: add desktop file
Date: Mon, 29 Apr 2024 20:36:17 +0000
Message-ID: <307759.rc1583722838@nixpkgs.nixlore.dev>
In-Reply-To: <307759.rc1583596250@nixpkgs.nixlore.dev>
References: <307759@nixpkgs.nixlore.dev> <307759.rc1583596250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307759#discussion_r1583722838
X-GitHub-Login: Alexis-Lapierre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
> @@ -32,6 +33,18 @@ python3Packages.buildPythonPackage rec {
>      qtcharts
>    ];
>  
> +  desktopItem = makeDesktopItem {

Thanks for the feedback!
I have applied your suggestion on commit 4fbe91c73b5b6d7edb03298ab1d1a50b16146f6e.
