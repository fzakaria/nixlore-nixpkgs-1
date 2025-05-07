From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.x3dh: init at 1.1.0
Date: Wed, 07 May 2025 15:52:32 +0000
Message-ID: <404210.rc2077973468@nixpkgs.nixlore.dev>
In-Reply-To: <404210.rc2072752350@nixpkgs.nixlore.dev>
References: <404210@nixpkgs.nixlore.dev> <404210.rc2072752350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404210#discussion_r2077973468
X-GitHub-Login: eljamm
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

> It definitely should be included by default IMO

I totally agree and interestingly enough, there are already [some discussions](https://github.com/NixOS/nixpkgs/pull/398131) around this.
