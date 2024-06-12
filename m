From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Wed, 12 Jun 2024 10:38:50 +0000
Message-ID: <319053.rc1636227307@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1636221989@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1636221989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1636227307
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +in
> +buildPythonPackage {
> +  pname = "rapidocr-onnxruntime";
> +  inherit version src;
> +  pyproject = true;
> +
> +  sourceRoot = "${src.name}/python";
> +  patches = [ ./setup-py-patch.patch ];

Might as well rename the patch to something more descriptive I think — the current name is very vague
