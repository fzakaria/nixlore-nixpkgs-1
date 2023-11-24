From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e3-core: init at 22.3.1
Date: Fri, 24 Nov 2023 21:59:30 +0000
Message-ID: <267758.rc1404656728@nixpkgs.nixlore.dev>
In-Reply-To: <267758.patch.80887851ff20@nixpkgs.nixlore.dev>
References: <267758@nixpkgs.nixlore.dev> <267758.patch.80887851ff20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267758#discussion_r1404656728
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    owner = "AdaCore";
> +    repo = "e3-core";
> +    rev = "v${version}";
> +    hash = "sha256-4StHOJldfeqApdF6D14Euzg9HvZ2e7G4/OQ0UrEbEIw=";
> +  };
> +
> +  patches = [ ./0001-use-distro-over-ld.patch ];
> +

```suggestion

  nativeBuildInputs = [ setuptools ];

```
