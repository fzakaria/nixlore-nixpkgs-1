From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnx: Fix build
Date: Mon, 15 Jan 2024 18:12:57 +0000
Message-ID: <281011.rc1452652558@nixpkgs.nixlore.dev>
In-Reply-To: <281011.patch.9d73e4c43c5a@nixpkgs.nixlore.dev>
References: <281011@nixpkgs.nixlore.dev> <281011.patch.9d73e4c43c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281011#discussion_r1452652558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -7,13 +7,14 @@
> [...]
> +, protobuf_21
>  , pybind11
>  , pytestCheckHook
>  , pythonOlder
>  , tabulate
>  , typing-extensions
>  , abseil-cpp
> +, pythonPackages

Using this is forbidden inside python-modules, use the packages directly.
