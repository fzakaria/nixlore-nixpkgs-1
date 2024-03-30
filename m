From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.kivy: 2.1.0 -> 2.3.0
Date: Sat, 30 Mar 2024 11:26:11 +0000
Message-ID: <300169.rc1545296791@nixpkgs.nixlore.dev>
In-Reply-To: <300169.patch.3bb637318bb7@nixpkgs.nixlore.dev>
References: <300169@nixpkgs.nixlore.dev> <300169.patch.3bb637318bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300169#discussion_r1545296791
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -61,6 +52,7 @@ buildPythonPackage rec {
>      pillow
>      pygments
>      requests
> +    packaging

Just nitpicking, but let's keep these lists alphabetically sorted
