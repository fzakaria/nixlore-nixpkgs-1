From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.objax: disable tests to fix build
Date: Wed, 01 Nov 2023 19:18:07 +0000
Message-ID: <264463.rc1379209223@nixpkgs.nixlore.dev>
In-Reply-To: <264463.rc1379180129@nixpkgs.nixlore.dev>
References: <264463@nixpkgs.nixlore.dev> <264463.rc1379180129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264463#discussion_r1379209223
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/objax/default.nix b/pkgs/development/python-modules/objax/default.nix
> @@ -40,6 +51,23 @@ buildPythonPackage rec {
>      "objax"
>    ];
>  
> +  catchConflicts = false;

I added a comment. Feel free to suggest another phrasing.
