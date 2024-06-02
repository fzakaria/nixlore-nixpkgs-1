From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Sun, 02 Jun 2024 22:50:56 +0000
Message-ID: <312985.rc1623666106@nixpkgs.nixlore.dev>
In-Reply-To: <312985.rc1620938917@nixpkgs.nixlore.dev>
References: <312985@nixpkgs.nixlore.dev> <312985.rc1620938917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312985#discussion_r1623666106
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -1,55 +1,64 @@
>  {
>    lib,
>    buildPythonPackage,
> -  fetchPypi,
> -  pytest,
> -  pytest-cov,
> -  pytest-xdist,

Tracking in https://github.com/NixOS/nixpkgs/issues/316759
