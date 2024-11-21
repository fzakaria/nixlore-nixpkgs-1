From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.linuxpy: init at 0.20.0
Date: Thu, 21 Nov 2024 13:16:20 +0000
Message-ID: <353823.rc1852045016@nixpkgs.nixlore.dev>
In-Reply-To: <353823.patch.8fb22f131508@nixpkgs.nixlore.dev>
References: <353823@nixpkgs.nixlore.dev> <353823.patch.8fb22f131508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353823#discussion_r1852045016
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linuxpy/default.nix b/pkgs/development/python-modules/linuxpy/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  pythonImportsCheck = [ "linuxpy" ];
> +
> +  # Checks depend on WARD testing framework which is broken
> +  doCheck = false;
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    python312Packages.ward

```suggestion
    ward
```
