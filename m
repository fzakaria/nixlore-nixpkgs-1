From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Wed, 13 Nov 2024 07:50:41 +0000
Message-ID: <355506.rc1839677575@nixpkgs.nixlore.dev>
In-Reply-To: <355506.rc1839099849@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.rc1839099849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1839677575
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kfactory/default.nix b/pkgs/development/python-modules/kfactory/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  pythonImportsCheck = [ "kfactory" ];
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  disabledTestPaths = [
> +    "tests/test_pdk.py"

3 tests are failing. I've reported the problem upstream and I'll add a link.
