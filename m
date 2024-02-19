From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.django-webpush: fix build
Date: Mon, 19 Feb 2024 11:22:02 +0000
Message-ID: <289926.rc1494401935@nixpkgs.nixlore.dev>
In-Reply-To: <289926.patch.aa10a5bb2a2f@nixpkgs.nixlore.dev>
References: <289926@nixpkgs.nixlore.dev> <289926.patch.aa10a5bb2a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289926#discussion_r1494401935
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-webpush/default.nix b/pkgs/development/python-modules/django-webpush/default.nix
> @@ -13,8 +12,6 @@ buildPythonPackage rec {
>    version = "0.3.4";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.7";
> -

Could you please leave this line?
This parameter is useful for those using the old Python.
