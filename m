From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datasette: fix failing app on aarch64-darwin
Date: Sun, 22 Dec 2024 16:21:37 +0000
Message-ID: <367389.rc1894985135@nixpkgs.nixlore.dev>
In-Reply-To: <367389.patch.abe2d081c370@nixpkgs.nixlore.dev>
References: <367389@nixpkgs.nixlore.dev> <367389.patch.abe2d081c370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367389#discussion_r1894985135
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasette/default.nix b/pkgs/development/python-modules/datasette/default.nix
> @@ -73,6 +73,7 @@ buildPythonPackage rec {
>      platformdirs
>      pluggy
>      pyyaml
> +    setuptools

I think it should be moved to `build-system`. Not sure. Anyone else can confirm?
