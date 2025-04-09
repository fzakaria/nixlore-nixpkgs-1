From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deltalake: 0.20.1 -> 0.25.5
Date: Wed, 09 Apr 2025 00:47:58 +0000
Message-ID: <395174.rc2034231406@nixpkgs.nixlore.dev>
In-Reply-To: <395174.patch.89d00af6f745@nixpkgs.nixlore.dev>
References: <395174@nixpkgs.nixlore.dev> <395174.patch.89d00af6f745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395174#discussion_r2034231406
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
> @@ -64,6 +65,7 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      pytestCheckHook
>      pandas
> +    polars

This should be in `optional-dependencies.polars` instead: https://github.com/delta-io/delta-rs/blob/python-v0.25.5/python/pyproject.toml#L41
Please also add the other optional dependencies.
