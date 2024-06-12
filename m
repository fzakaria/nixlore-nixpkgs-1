From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.natural: init at 0.2.0
Date: Wed, 12 Jun 2024 08:22:03 +0000
Message-ID: <318827.rc1636032558@nixpkgs.nixlore.dev>
In-Reply-To: <318827.patch.b2d959d25b46@nixpkgs.nixlore.dev>
References: <318827@nixpkgs.nixlore.dev> <318827.patch.b2d959d25b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318827#discussion_r1636032558
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natural/default.nix b/pkgs/development/python-modules/natural/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "natural";
> +  version = "0.2.0";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "tehmaze";
> +    repo = "natural";
> +    rev = "${version}";

```suggestion
    rev = "refs/tags/${version}";
```
Helps to avoid branch/tag confusion.
