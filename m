From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.omemo: init at 1.2.0, python3Packages.twomemo: init at 1.1.0, python3Packages.oldmemo: init at 1.1.0
Date: Thu, 15 May 2025 19:50:13 +0000
Message-ID: <407423.rc2091863542@nixpkgs.nixlore.dev>
In-Reply-To: <407423.patch.5ad9000aba60@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev> <407423.patch.5ad9000aba60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423#discussion_r2091863542
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omemo/default.nix b/pkgs/development/python-modules/omemo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "python-omemo";
> +    tag = "v${version}";
> +    hash = "sha256-egb4UFoF/gS3LKutArnJSXxDYH/xyBLOxWec98rOT9Y=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
