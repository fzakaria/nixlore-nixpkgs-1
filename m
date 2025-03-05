From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.guidata: skip crashing tests on darwin
Date: Wed, 05 Mar 2025 08:42:33 +0000
Message-ID: <387050.rc1980942503@nixpkgs.nixlore.dev>
In-Reply-To: <387050.patch.04e9a8e5ba8b@nixpkgs.nixlore.dev>
References: <387050@nixpkgs.nixlore.dev> <387050.patch.04e9a8e5ba8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387050#discussion_r1980942503
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
> @@ -1,15 +1,17 @@
> [...]
>    fetchFromGitHub,
>  
>    # build-system
>    setuptools,
>  
>    # dependencies
> +  distutils,
> +  h5py,

It would have been nice to put the alphabetical ordering in a different commit.
