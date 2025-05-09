From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylit: init at 0.8.0
Date: Fri, 09 May 2025 21:24:15 +0000
Message-ID: <404882.rc2082518634@nixpkgs.nixlore.dev>
In-Reply-To: <404882.rc2082515625@nixpkgs.nixlore.dev>
References: <404882@nixpkgs.nixlore.dev> <404882.rc2082515625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404882#discussion_r2082518634
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylit/default.nix b/pkgs/development/python-modules/pylit/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  pythonImportsCheck = [ "pylit" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [ "test" ];

Some tests under directory contribs are badly written. No idea how to fix these tests.
