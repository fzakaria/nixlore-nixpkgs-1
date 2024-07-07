From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyinstaller: init at 6.8.0, with dependencies
Date: Sun, 07 Jul 2024 14:18:16 +0000
Message-ID: <319604.rc1667703871@nixpkgs.nixlore.dev>
In-Reply-To: <319604.rc1665571129@nixpkgs.nixlore.dev>
References: <319604@nixpkgs.nixlore.dev> <319604.rc1665571129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319604#discussion_r1667703871
X-GitHub-Login: h7x4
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

The reason I set it to master is because they always update this file after they set the tag (e.g. see https://github.com/pyinstaller/pyinstaller-hooks-contrib/blob/v2024.7/CHANGELOG.rst). Would it be better if I added a comment, explaining why it is set as it is?
