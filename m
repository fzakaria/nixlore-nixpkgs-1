From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.dask-awkward: 2023.10.1 -> 2023.10.2, python311Packages.awkward: 2.4.6 -> 2.4.8, python311Packages.dask: 2023.10.0 -> 2023.10.1
Date: Tue, 31 Oct 2023 07:13:49 +0000
Message-ID: <263709.rc1377141207@nixpkgs.nixlore.dev>
In-Reply-To: <263709.rc1376864275@nixpkgs.nixlore.dev>
References: <263709@nixpkgs.nixlore.dev> <263709.rc1376864275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263709#discussion_r1377141207
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
> @@ -23,14 +23,16 @@
>  
>  buildPythonPackage rec {
>    pname = "awkward";
> -  version = "2.4.6";
> +  version = "2.5.0rc0";

We actually wait. At first, I wanted to ship `2.4.7` but it contains a bug and thus has been yanked.
I have marked this PR as a draft while waiting for `2.4.8` to be released.
(The `2.5.0rc0` was just to try building it).
