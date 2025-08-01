From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.viser: init at 1.0.0, python3Packages.yourdfpy: init at 0.0.58, python3Packages.plyfile: 1.0.2 -> 1.1.2, python3Packages.robot-descriptions: init at 1.2.0
Date: Fri, 01 Aug 2025 12:47:29 +0000
Message-ID: <421548.rc2247892533@nixpkgs.nixlore.dev>
In-Reply-To: <421548.patch.ce831d3f9368@nixpkgs.nixlore.dev>
References: <421548@nixpkgs.nixlore.dev> <421548.patch.ce831d3f9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421548#discussion_r2247892533
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yourdfpy/default.nix b/pkgs/development/python-modules/yourdfpy/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    trimesh
> +    numpy
> +    six
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
