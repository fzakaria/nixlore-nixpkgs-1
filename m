From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix cross compilation
Date: Fri, 12 Apr 2024 11:59:53 +0000
Message-ID: <299031.rc1562451702@nixpkgs.nixlore.dev>
In-Reply-To: <299031.patch.553ab357e867@nixpkgs.nixlore.dev>
References: <299031@nixpkgs.nixlore.dev> <299031.patch.553ab357e867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299031#discussion_r1562451702
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -123,6 +123,12 @@ buildPythonPackage rec {
>      "test_partialfunction"
>    ];
>  
> +  disabledTestPaths = [

Also, is there a reason why you used `disabledTestPaths` instead of `disabledTests`?
