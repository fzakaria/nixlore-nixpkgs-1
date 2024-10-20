From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.deepdiff: 7.0.1 -> 8.0.1
Date: Sun, 20 Oct 2024 00:35:57 +0000
Message-ID: <348567.rc1807541656@nixpkgs.nixlore.dev>
In-Reply-To: <348567.rc1802180099@nixpkgs.nixlore.dev>
References: <348567@nixpkgs.nixlore.dev> <348567.rc1802180099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348567#discussion_r1807541656
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
> @@ -56,6 +67,9 @@ buildPythonPackage rec {
>      pytestCheckHook
>      python-dateutil
>      tomli-w
> +    polars
> +    pandas
> +    pytest-benchmark

> > We don't want to instrument benchmarks in check phase. It will only slow down the build server.
> 
> I too wanted to avoid that, but I don't know how to make the build phase pass without this :/.

Same here - disabled the relevant tests.
