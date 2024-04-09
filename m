From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.arviz: 0.17.1 -> 0.18.0
Date: Tue, 09 Apr 2024 21:50:36 +0000
Message-ID: <301743.rc1558338068@nixpkgs.nixlore.dev>
In-Reply-To: <301743.patch.b993e9c7b3d3@nixpkgs.nixlore.dev>
References: <301743@nixpkgs.nixlore.dev> <301743.patch.b993e9c7b3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301743#discussion_r1558338068
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
> @@ -52,6 +55,7 @@ buildPythonPackage rec {
>      pandas
>      scipy
>      setuptools

Suspicious! There's no `build-system` argument and we're propagating `packagin` and `setuptools` without any comments as to why
