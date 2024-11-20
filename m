From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mighty-mike: init at 3.0.2-unstable
Date: Wed, 20 Nov 2024 13:43:17 +0000
Message-ID: <355139.rc1850341279@nixpkgs.nixlore.dev>
In-Reply-To: <355139.patch.86014b26f55c@nixpkgs.nixlore.dev>
References: <355139@nixpkgs.nixlore.dev> <355139.patch.86014b26f55c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355139#discussion_r1850341279
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mighty-mike/package.nix b/pkgs/by-name/mi/mighty-mike/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    makeWrapper
> +  ];
> +  buildInputs = [ SDL2 ];

```suggestion
  nativeBuildInputs = [
    SDL2
    cmake
    makeWrapper
  ];

  buildInputs = [ SDL2 ];

  strictDeps = true;
```
