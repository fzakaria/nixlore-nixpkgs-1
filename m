From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.netbox-floorplan-plugin: init at 0.6.0
Date: Sun, 05 Jan 2025 18:53:46 +0000
Message-ID: <367107.rc1903322056@nixpkgs.nixlore.dev>
In-Reply-To: <367107.patch.c3723a32318a@nixpkgs.nixlore.dev>
References: <367107@nixpkgs.nixlore.dev> <367107.patch.c3723a32318a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367107#discussion_r1903322056
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix b/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "netbox-community";
> +    repo = "netbox-floorplan-plugin";
> +    rev = version;
> +    hash = "sha256-tN07cZKNBPraGnvKZlPEg0t8fusDkBc2S41M3f5q3kc=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
