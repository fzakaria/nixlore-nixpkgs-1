From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pylint: 2.17.5 -> 3.0.1, python311Packages.astroid: 2.15.6 -> 3.0.1, nbqa: 1.7.0 -> 1.7.1
Date: Sat, 02 Dec 2023 18:06:05 +0000
Message-ID: <269847.rc1412848112@nixpkgs.nixlore.dev>
In-Reply-To: <269847.rc1412846678@nixpkgs.nixlore.dev>
References: <269847@nixpkgs.nixlore.dev> <269847.rc1412846678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269847#discussion_r1412848112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
> @@ -16,41 +16,34 @@
> [...]
>      pytestCheckHook
> -    typing-extensions
>    ];
>  
>    disabledTests = [
>      # DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('tests.testdata.python3.data.path_pkg_resources_1.package')`.
> -    "test_identify_old_namespace_package_protocol"
> +    # "test_identify_old_namespace_package_protocol"

Yes sure, I am trying to build without it at the moment.
I will remove it completely if it succeeds. Sorry for the useless push.
