From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyside6-qtads: init at 4.3.1.1
Date: Sun, 16 Feb 2025 21:47:44 +0000
Message-ID: <370105.rc1957421960@nixpkgs.nixlore.dev>
In-Reply-To: <370105.patch.32160302b972@nixpkgs.nixlore.dev>
References: <370105@nixpkgs.nixlore.dev> <370105.patch.32160302b972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370105#discussion_r1957421960
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6-qtads/default.nix b/pkgs/development/python-modules/pyside6-qtads/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  # runtime deps check fails on the pyside6-essentials virtual package
> +  dontCheckRuntimeDeps = true;
> +
> +  pythonImportsCheck = [ "PySide6QtAds" ];
> +
> +  meta = {
> +    description = "Python bindings to Qt Advanced Docking System for PySide6";
> +    homepage = "https://github.com/mborgerson/pyside6_qtads";

add changelog
