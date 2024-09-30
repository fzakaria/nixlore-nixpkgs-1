From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.biothings-client: init at 0.3.1
Date: Mon, 30 Sep 2024 09:30:49 +0000
Message-ID: <344340.rc1780749513@nixpkgs.nixlore.dev>
In-Reply-To: <344340.rc1779848105@nixpkgs.nixlore.dev>
References: <344340@nixpkgs.nixlore.dev> <344340.rc1779848105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344340#discussion_r1780749513
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biothings-client/default.nix b/pkgs/development/python-modules/biothings-client/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  requests,
> +}:
> +buildPythonPackage rec {
> +  pname = "biothings-client";
> +  version = "0.3.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

You can use the attributes `disabledTests` and `disabledTestPaths`.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook
