From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openmpi: 4.1.6 -> 5.0.3
Date: Tue, 16 Jul 2024 18:03:54 +0000
Message-ID: <327438.rc1679835630@nixpkgs.nixlore.dev>
In-Reply-To: <327438.patch.b0d8554f3c9c@nixpkgs.nixlore.dev>
References: <327438@nixpkgs.nixlore.dev> <327438.patch.b0d8554f3c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327438#discussion_r1679835630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prrte/package.nix b/pkgs/by-name/pr/prrte/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs ./autogen.pl
> +    patchShebangs ./config

```suggestion
    patchShebangs ./autogen.pl ./config
```
nit
