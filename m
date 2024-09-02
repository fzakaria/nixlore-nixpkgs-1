From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtv-dl: init at 0.23.25
Date: Mon, 02 Sep 2024 09:46:18 +0000
Message-ID: <270215.rc1740630230@nixpkgs.nixlore.dev>
In-Reply-To: <270215@nixpkgs.nixlore.dev>
References: <270215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270215#discussion_r1740630230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mtv-dl/default.nix b/pkgs/tools/misc/mtv-dl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    poetry-core
> +    poetry-dynamic-versioning
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  build-system = with python3.pkgs; [
    poetry-core
    poetry-dynamic-versioning
  ];

  dependencies = with python3.pkgs; [
```
