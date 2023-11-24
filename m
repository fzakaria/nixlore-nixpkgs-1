From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Fri, 24 Nov 2023 13:29:33 +0000
Message-ID: <269358.rc1404356539@nixpkgs.nixlore.dev>
In-Reply-To: <269358.rc1403200533@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.rc1403200533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1404356539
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

I think we can add [these tests](https://github.com/linien-org/linien/tree/master/tests) like ipykernel. 
https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/development/python-modules/ipykernel
