From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 2.0.1 -> 2.1.1
Date: Wed, 05 Mar 2025 18:53:45 +0000
Message-ID: <387217.rc1982024323@nixpkgs.nixlore.dev>
In-Reply-To: <387217.rc1981767284@nixpkgs.nixlore.dev>
References: <387217@nixpkgs.nixlore.dev> <387217.rc1981767284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387217#discussion_r1982024323
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
> @@ -136,6 +131,11 @@ buildPythonPackage rec {
>      "test_env_system_packages_are_relative_to_lib"
>      "test_install_warning_corrupt_root"
>      "test_project_plugins_are_installed_in_project_folder"
> +    # https://github.com/python-poetry/poetry/pull/9939
> +    # The PR is outdated and the test are failing, so disable it for now

Updating to updated version of your PR 🙂
