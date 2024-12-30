From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.patchpy: init at 2.0.4
Date: Mon, 30 Dec 2024 14:02:23 +0000
Message-ID: <317377.rc1899564983@nixpkgs.nixlore.dev>
In-Reply-To: <317377.rc1899201012@nixpkgs.nixlore.dev>
References: <317377@nixpkgs.nixlore.dev> <317377.rc1899201012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317377#discussion_r1899564983
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patchpy/default.nix b/pkgs/development/python-modules/patchpy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [ more-itertools ];
> +
> +  pythonImportsCheck = [ "patchpy" ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +

All python modules have an update script based on PyPI
