From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.unicode-slugify: drop nose dependency
Date: Fri, 26 Jul 2024 16:28:55 +0000
Message-ID: <329998.rc1693324868@nixpkgs.nixlore.dev>
In-Reply-To: <329998.patch.f7df69b5b9d3@nixpkgs.nixlore.dev>
References: <329998@nixpkgs.nixlore.dev> <329998.patch.f7df69b5b9d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329998#discussion_r1693324868
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicode-slugify/default.nix b/pkgs/development/python-modules/unicode-slugify/default.nix
> @@ -18,16 +18,20 @@ buildPythonPackage rec {
>      sha256 = "25f424258317e4cb41093e2953374b3af1f23097297664731cdb3ae46f6bd6c3";
>    };
>  
> +  patches = [ ./use_pytest_instead_of_nose.patch ];

This should ideally be sent upstream. We may also want to include https://github.com/mozilla/unicode-slugify/pull/41.
