From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tables: fix build
Date: Sat, 20 Jan 2024 17:45:48 +0000
Message-ID: <282289.rc1460572950@nixpkgs.nixlore.dev>
In-Reply-To: <282289.rc1460397002@nixpkgs.nixlore.dev>
References: <282289@nixpkgs.nixlore.dev> <282289.rc1460397002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282289#discussion_r1460572950
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tables/default.nix b/pkgs/development/python-modules/tables/default.nix
> @@ -32,20 +31,6 @@ buildPythonPackage rec {
>      hash = "sha256-1HAmPC5QxLfIY1oNmawf8vnnBMJNceX6M8RSnn0K2cM=";
>    };
>  
> -  patches = [
> -    (fetchpatch {
> -      name = "numpy-1.25-compatibility.patch";

The fixes are already in 3.9.2, so the patches don't apply.
