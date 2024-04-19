From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlpui: init at 1.6.5
Date: Fri, 19 Apr 2024 17:57:15 +0000
Message-ID: <305278.rc1572725693@nixpkgs.nixlore.dev>
In-Reply-To: <305278.rc1572659445@nixpkgs.nixlore.dev>
References: <305278@nixpkgs.nixlore.dev> <305278.rc1572659445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305278#discussion_r1572725693
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlpui/package.nix b/pkgs/by-name/tl/tlpui/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +, pciutils
> +, python3Packages
> +, substituteAll
> +, tlp
> +, usbutils
> +, wrapGAppsHook
> +}:
> +python3Packages.buildPythonPackage rec {

Oops, that was a goof, good catch
