From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Fri, 01 Dec 2023 10:48:06 +0000
Message-ID: <269358.rc1411928161@nixpkgs.nixlore.dev>
In-Reply-To: <269358.rc1403200533@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.rc1403200533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1411928161
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    importlib-metadata
> +    numpy
> +    rpyc
> +    scipy
> +  ];
> +

The `tests.nix` file seems good, but why do we run the tests through it and not straight with `pytestCheckHook`?
