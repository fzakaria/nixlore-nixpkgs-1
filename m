From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.django-webpush: fix build
Date: Mon, 19 Feb 2024 11:25:00 +0000
Message-ID: <289926.rc1494405326@nixpkgs.nixlore.dev>
In-Reply-To: <289926.patch.aa10a5bb2a2f@nixpkgs.nixlore.dev>
References: <289926@nixpkgs.nixlore.dev> <289926.patch.aa10a5bb2a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289926#discussion_r1494405326
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-webpush/default.nix b/pkgs/development/python-modules/django-webpush/default.nix
> @@ -32,8 +29,9 @@ buildPythonPackage rec {
>      pywebpush
>    ];
>  
> -  # nothing to test
> -  doCheck = false;

This is important information to show that we did not forget to run the test.
