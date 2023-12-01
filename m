From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Fri, 01 Dec 2023 14:34:01 +0000
Message-ID: <269358.rc1412179540@nixpkgs.nixlore.dev>
In-Reply-To: <269358.rc1403200533@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.rc1403200533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1412179540
X-GitHub-Login: natsukium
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

This is because this repository has a monorepo like structure.
linien-common, linien-client, ... packages are in the subdirectory, but tests is defined at the top level.
