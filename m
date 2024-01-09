From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scipy: Disable tests on i686
Date: Tue, 09 Jan 2024 21:36:00 +0000
Message-ID: <277306.rc1446640972@nixpkgs.nixlore.dev>
In-Reply-To: <277306.rc1445384392@nixpkgs.nixlore.dev>
References: <277306@nixpkgs.nixlore.dev> <277306.rc1445384392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277306#discussion_r1446640972
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -123,6 +123,9 @@ in buildPythonPackage {
>      "hyp2f1_test_case47"
>      "hyp2f1_test_case3"
>      "test_uint64_max"
> +  ] ++ lib.optionals (stdenv.isi686) [

@SuperSandro2000 , done.
