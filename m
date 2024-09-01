From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Sun, 01 Sep 2024 16:26:53 +0000
Message-ID: <327446.rc1740157864@nixpkgs.nixlore.dev>
In-Reply-To: <327446.patch.fbfa8e21e6e5@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev> <327446.patch.fbfa8e21e6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1740157864
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  dependencies = [
> +    qtpy
> +    h5py
> +    requests
> +    tomli
> +  ];
> +  nativeCheckInputs = [

```suggestion
  ];

  nativeCheckInputs = [
```
