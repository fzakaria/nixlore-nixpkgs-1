From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tables: fix build
Date: Sat, 20 Jan 2024 11:54:10 +0000
Message-ID: <282289.rc1460397002@nixpkgs.nixlore.dev>
In-Reply-To: <282289.patch.7609aa254f7b@nixpkgs.nixlore.dev>
References: <282289@nixpkgs.nixlore.dev> <282289.patch.7609aa254f7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282289#discussion_r1460397002
X-GitHub-Login: viraptor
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

What's the story with the patches? They're not mentioned in the PR.
