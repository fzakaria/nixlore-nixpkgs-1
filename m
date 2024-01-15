From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.recursive-pth-loader: rename from recursivePthLoader
Date: Mon, 15 Jan 2024 00:51:21 +0000
Message-ID: <279384.rc1451840750@nixpkgs.nixlore.dev>
In-Reply-To: <279384.rc1451787796@nixpkgs.nixlore.dev>
References: <279384@nixpkgs.nixlore.dev> <279384.rc1451787796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279384#discussion_r1451840750
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -98,8 +98,4 @@ in {
>    python = toPythonModule python;
>    # Dont take pythonPackages from "global" pkgs scope to avoid mixing python versions
>    pythonPackages = self;
> -
> -  # Remove?
> -  recursivePthLoader = toPythonModule (callPackage ../../../development/python-modules/recursive-pth-loader { });

Ok, well, seems reasonable to try to move it and see what happens. Either it's safe and good, or we learn something =)
