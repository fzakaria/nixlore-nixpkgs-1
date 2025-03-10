From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mobsf: init at 4.3.0
Date: Mon, 10 Mar 2025 12:17:40 +0000
Message-ID: <363017.rc1987171599@nixpkgs.nixlore.dev>
In-Reply-To: <363017.patch.5727d2d25972@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev> <363017.patch.5727d2d25972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017#discussion_r1987171599
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apksigtool/default.nix b/pkgs/development/python-modules/apksigtool/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pyasn1-modules,
> +  simplejson,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "apksigtool";
> +  version = "0.1.0";
> +

```suggestion
  pyproject = true;
```
