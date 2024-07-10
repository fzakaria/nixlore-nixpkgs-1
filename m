From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icoextract: use thumbnailer from upstream
Date: Wed, 10 Jul 2024 10:29:58 +0000
Message-ID: <312909.rc1672028306@nixpkgs.nixlore.dev>
In-Reply-To: <312909.patch.0c5ebda70a44@nixpkgs.nixlore.dev>
References: <312909@nixpkgs.nixlore.dev> <312909.patch.0c5ebda70a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312909#discussion_r1672028306
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icoextract/package.nix b/pkgs/by-name/ic/icoextract/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "icoextract";
> +  version = "0.1.5";
> +  pyproject = true;
> +
> +  disabled = python3Packages.pythonOlder "3.8";

```suggestion
```

We don't have it
