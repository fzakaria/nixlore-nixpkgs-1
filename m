From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desktopToDarwinBundle: fix 16x, 32x app icons
Date: Fri, 22 Nov 2024 20:37:41 +0000
Message-ID: <358247.rc1854628481@nixpkgs.nixlore.dev>
In-Reply-To: <358247.patch.059ac8281d2c@nixpkgs.nixlore.dev>
References: <358247@nixpkgs.nixlore.dev> <358247.patch.059ac8281d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358247#discussion_r1854628481
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icnsutil/default.nix b/pkgs/development/python-modules/icnsutil/default.nix
> @@ -20,6 +21,8 @@ buildPythonPackage rec {
>      hash = "sha256-tiq8h6s2noWLBIOIWcj8jfSqJFN01ee2uoHN4aFwn7s=";
>    };
>  
> +  dependencies = [ pillow ];

Necessary for `icnsutil convert` to work
