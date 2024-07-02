From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phraze: init at 0.3.11
Date: Tue, 02 Jul 2024 16:38:52 +0000
Message-ID: <323762.rc1662850433@nixpkgs.nixlore.dev>
In-Reply-To: <323762.patch.f2c901e29480@nixpkgs.nixlore.dev>
References: <323762@nixpkgs.nixlore.dev> <323762.patch.f2c901e29480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323762#discussion_r1662850433
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phraze/package.nix b/pkgs/by-name/ph/phraze/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "sts10";
> +    repo = "phraze";
> +    rev = "v${version}";
> +    hash = "sha256-Kg3s5iNQajGFT1+YJFdCvq6UoFJS/YDfhdAOp6xV8w4=";
> +  };
> +

Consider enabling tests, they seem reasonable.

```suggestion

  doCheck = true;

```
