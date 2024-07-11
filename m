From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_mypy:_1.10.0_=E2=86=92_1.10.1?=
Date: Thu, 11 Jul 2024 15:34:45 +0000
Message-ID: <324867.rc1674238545@nixpkgs.nixlore.dev>
In-Reply-To: <324867.rc1672708098@nixpkgs.nixlore.dev>
References: <324867@nixpkgs.nixlore.dev> <324867.rc1672708098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324867#discussion_r1674238545
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
> @@ -56,6 +57,11 @@ buildPythonPackage rec {
>      ++ cachecontrol.optional-dependencies.filecache
>      ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
>  
> +  patches = [ (fetchpatch {
> +    url = "https://patch-diff.githubusercontent.com/raw/common-workflow-language/schema_salad/pull/840.patch";

The PR in question was already merged, so it can't be modified AFAIK.
