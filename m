From: "Rodev007" <Rodev007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.x3dh: init at 1.1.0
Date: Wed, 07 May 2025 16:21:10 +0000
Message-ID: <404210.rc2078022487@nixpkgs.nixlore.dev>
In-Reply-To: <404210.rc2072752350@nixpkgs.nixlore.dev>
References: <404210@nixpkgs.nixlore.dev> <404210.rc2072752350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404210#discussion_r2078022487
X-GitHub-Login: Rodev007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x3dh/default.nix b/pkgs/development/python-modules/x3dh/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "x3dh" ];
> +
> +  passthru.updateScript = nix-update-script { };

Thanks for pointing this out. You were absolutely right, the script is already included in `buildPythonPackage`. I have already fixed it.
