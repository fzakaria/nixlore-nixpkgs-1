From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.podgen: init at 1.1.0
Date: Thu, 16 Jan 2025 06:58:23 +0000
Message-ID: <371959.rc1917844176@nixpkgs.nixlore.dev>
In-Reply-To: <371959.patch.1f95d5851082@nixpkgs.nixlore.dev>
References: <371959@nixpkgs.nixlore.dev> <371959.patch.1f95d5851082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371959#discussion_r1917844176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/podgen/default.nix b/pkgs/development/python-modules/podgen/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "podgen" ];
> +
> +  meta = {
> +    description = "Python module to generate Podcast feeds";
> +    downloadPage = "https://github.com/tobinus/python-podgen";
> +    homepage = "https://podgen.readthedocs.io/en/latest/";

```suggestion
    homepage = "https://podgen.readthedocs.io/en/latest/";
    changelog = "[https://github.com/tobinus/python-podgen/blob/develop/CHANGELOG.md";](https://github.com/tobinus/python-podgen/blob/v${version}/CHANGELOG.md";
```
