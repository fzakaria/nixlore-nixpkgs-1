From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rtfunicode: init at 1.4
Date: Mon, 05 Feb 2024 14:40:47 +0000
Message-ID: <285275.rc1478361337@nixpkgs.nixlore.dev>
In-Reply-To: <285275.patch.2b42796b5d81@nixpkgs.nixlore.dev>
References: <285275@nixpkgs.nixlore.dev> <285275.patch.2b42796b5d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285275#discussion_r1478361337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtfunicode/default.nix b/pkgs/development/python-modules/rtfunicode/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = ["rtfunicode"];
> +
> +  nativeBuildInputs = [ unittestCheckHook ];
> +
> +  propagatedBuildInputs = [ ];
> +

```suggestion
  nativeBuildInputs = [ unittestCheckHook ];

  pythonImportsCheck = [ "rtfunicode" ];

```
