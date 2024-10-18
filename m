From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.torchbench: 0.0.31
Date: Fri, 18 Oct 2024 09:31:59 +0000
Message-ID: <349472.rc1806191590@nixpkgs.nixlore.dev>
In-Reply-To: <349472.patch.cf5c8c3369f0@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev> <349472.patch.cf5c8c3369f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472#discussion_r1806191590
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monkeytype/default.nix b/pkgs/development/python-modules/monkeytype/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "MonkeyType";
> +    rev = "v${version}";
> +    hash = "sha256-DQ/3go53+0PQkhZcL2dX8MI/z4Iq7kTYd5EbacMNxT4=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
Added automatically by `nix-init` but not needed.
-> Same for the other two packages.
