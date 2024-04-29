From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: add desktop file
Date: Mon, 29 Apr 2024 19:00:30 +0000
Message-ID: <307759.rc1583596250@nixpkgs.nixlore.dev>
In-Reply-To: <307759.patch.4fbe91c73b5b@nixpkgs.nixlore.dev>
References: <307759@nixpkgs.nixlore.dev> <307759.patch.4fbe91c73b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307759#discussion_r1583596250
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
> @@ -32,6 +33,18 @@ python3Packages.buildPythonPackage rec {
>      qtcharts
>    ];
>  
> +  desktopItem = makeDesktopItem {

better to use `desktopItems` (It's a list of the "desktopItem" stuff) and add `copyDesktopItems` in `nativeBuildInputs`
