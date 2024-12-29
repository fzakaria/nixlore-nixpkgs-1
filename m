From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.patchpy: init at 2.0.4
Date: Sun, 29 Dec 2024 22:22:11 +0000
Message-ID: <317377.rc1899201191@nixpkgs.nixlore.dev>
In-Reply-To: <317377.patch.0c3b0a27b911@nixpkgs.nixlore.dev>
References: <317377@nixpkgs.nixlore.dev> <317377.patch.0c3b0a27b911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317377#discussion_r1899201191
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patchpy/default.nix b/pkgs/development/python-modules/patchpy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  hatchling,
> +  more-itertools,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage {
> +  pname = "patchpy";
> +  version = "2.0.3-unstable-2024-05-26";

Any reason we're using an unstable version? PyPI seems to have versions listed, so the unstable suffix seems unnecessary:

https://pypi.org/project/patchpy/2.0.3/#history

Also, the latest version is now 2.0.4
