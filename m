From: "harvidsen" <harvidsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deltalake: 0.20.1 -> 0.25.5
Date: Wed, 09 Apr 2025 06:38:28 +0000
Message-ID: <395174.rc2034563062@nixpkgs.nixlore.dev>
In-Reply-To: <395174.rc2034231406@nixpkgs.nixlore.dev>
References: <395174@nixpkgs.nixlore.dev> <395174.rc2034231406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395174#discussion_r2034563062
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
> @@ -64,6 +65,7 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      pytestCheckHook
>      pandas
> +    polars

Are optional-dependencies available in the check phase? Because polars is needed for pytest to succeed.
