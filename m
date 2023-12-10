From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.grafanalib: init at 0.7.0
Date: Sun, 10 Dec 2023 06:11:18 +0000
Message-ID: <271882.rc1421690896@nixpkgs.nixlore.dev>
In-Reply-To: <271882.patch.108b82645e4d@nixpkgs.nixlore.dev>
References: <271882@nixpkgs.nixlore.dev> <271882.patch.108b82645e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271882#discussion_r1421690896
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grafanalib/default.nix b/pkgs/development/python-modules/grafanalib/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "weaveworks";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-yQIDAQMG84onYWqBxIl5IXSaBlJBO/uUIy4CVvoFyGk=";
> +  };
> +

```suggestion

  nativeBuildInputs = [ setuptools ];

```
