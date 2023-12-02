From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Sat, 02 Dec 2023 21:39:42 +0000
Message-ID: <269358.rc1412880435@nixpkgs.nixlore.dev>
In-Reply-To: <269358.rc1403200533@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.rc1403200533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1412880435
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

> This is because this repository has a monorepo like structure. linien-common, linien-client, ... packages are in the subdirectory, but tests is defined at the top level.

Thanks for the explanation.

Marked as resolved.
