From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.dask-awkward: 2023.10.1 -> 2023.10.2, python311Packages.awkward: 2.4.6 -> 2.4.8, python311Packages.dask: 2023.10.0 -> 2023.10.1
Date: Mon, 30 Oct 2023 22:26:48 +0000
Message-ID: <263709.rc1376864275@nixpkgs.nixlore.dev>
In-Reply-To: <263709.patch.439e57613cd5@nixpkgs.nixlore.dev>
References: <263709@nixpkgs.nixlore.dev> <263709.patch.439e57613cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263709#discussion_r1376864275
X-GitHub-Login: SomeoneSerge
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

Fine by me, but is there a reason we don't wait for the release?
