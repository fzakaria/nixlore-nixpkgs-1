From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyamlboot: init at 1.0.0
Date: Wed, 30 Oct 2024 04:53:40 +0000
Message-ID: <352028.rc1821872799@nixpkgs.nixlore.dev>
In-Reply-To: <352028.rc1821814270@nixpkgs.nixlore.dev>
References: <352028@nixpkgs.nixlore.dev> <352028.rc1821814270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352028#discussion_r1821872799
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyamlboot/package.nix b/pkgs/by-name/py/pyamlboot/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    pyusb
> +    wheel
> +    setuptools
> +  ];
> +

Done
