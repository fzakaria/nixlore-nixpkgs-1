From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mu-editor: init at 1.1.0-alpha.2
Date: Mon, 01 Jan 2024 19:39:12 +0000
Message-ID: <277443.rc1439075926@nixpkgs.nixlore.dev>
In-Reply-To: <277443.patch.2d82fc0fd14d@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev> <277443.patch.2d82fc0fd14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443#discussion_r1439075926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgzero/default.nix b/pkgs/development/python-modules/pgzero/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [
> +    setuptools
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  nativeBuildInputs = [
    setuptools
    wheel
  ];

  propagatedBuildInputs = [
```
