From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 20:55:07 +0000
Message-ID: <290743.rc1503285404@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.2e8d778994b4@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.2e8d778994b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503285404
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/tests/non-syntactical-callPackage-by-name/all-packages.nix b/pkgs/test/nixpkgs-check-by-name/tests/non-syntactical-callPackage-by-name/all-packages.nix
> @@ -2,5 +2,4 @@ self: super: {
>  
>    bar = (x: x) self.callPackage ./pkgs/by-name/fo/foo/package.nix { someFlag = true; };
>    foo = self.bar;
> -

This isn't a meaningful or load-bearing change, right?
