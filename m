From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picocrypt: init at 1.34
Date: Fri, 28 Jun 2024 11:21:52 +0000
Message-ID: <322846.rc1658541859@nixpkgs.nixlore.dev>
In-Reply-To: <322846.patch.ead4ee2f6f61@nixpkgs.nixlore.dev>
References: <322846@nixpkgs.nixlore.dev> <322846.patch.ead4ee2f6f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322846#discussion_r1658541859
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt/package.nix b/pkgs/by-name/pi/picocrypt/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    repo = "Picocrypt";
> +    rev = version;
> +    hash = "sha256-TO72s8v0cpyKjvi0b74vux3+VzTfW540Drtr2bD5xVw=";
> +  };
> +
> +  sourceRoot = "${src.name}/src";
> +
> +  vendorHash = "sha256-W982HiosXvDadMJJ0wP6AsalQ/uxklSbbmFp26XQEhM=";

```suggestion
  vendorHash = "sha256-W982HiosXvDadMJJ0wP6AsalQ/uxklSbbmFp26XQEhM=";

```
