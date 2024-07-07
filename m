From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyinstaller: init at 6.8.0, with dependencies
Date: Sun, 07 Jul 2024 15:14:32 +0000
Message-ID: <319604.rc1667713841@nixpkgs.nixlore.dev>
In-Reply-To: <319604.rc1665571129@nixpkgs.nixlore.dev>
References: <319604@nixpkgs.nixlore.dev> <319604.rc1665571129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319604#discussion_r1667713841
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      The word "hook" is used for two kinds of files. A runtime hook helps the bootloader to launch an app,
> +      setting up the environment. A package hook (there are several types of those) tells PyInstaller
> +      what to include in the final app - such as the data files and (hidden) imports mentioned above.
> +      This repository is a collection of hooks for many packages, and allows PyInstaller to work with these packages seamlessly.
> +    '';
> +    homepage = "https://github.com/pyinstaller/pyinstaller-hooks-contrib";
> +    downloadPage = "https://pypi.org/project/pyinstaller-hooks-contrib";
> +    changelog = "https://github.com/pyinstaller/pyinstaller-hooks-contrib/blob/master/CHANGELOG.rst";

Probably file an issue upstream regarding this and link that issue here. Even if its not fixed, an issue seems like a better reference, IMO.
