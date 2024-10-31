From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: python311Packages.nerfstudio: init at 1.1.2
Date: Thu, 31 Oct 2024 09:21:40 +0000
Message-ID: <320599.rc1824132845@nixpkgs.nixlore.dev>
In-Reply-To: <320599.patch.6909fb9a9443@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev> <320599.patch.6909fb9a9443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599#discussion_r1824132845
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nerfstudio/default.nix b/pkgs/development/python-modules/nerfstudio/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = [ "nerfstudio" ];
> +
> +  meta = {
> +    description = "A collaboration friendly studio for NeRFs";
> +    homepage = "https://github.com/nerfstudio-project/nerfstudio";
> +    license = lib.licenses.asl20;

```suggestion
    homepage = "https://github.com/nerfstudio-project/nerfstudio";*
    changelog = "https://github.com/nerfstudio-project/nerfstudio/releases/tag/v${version}";
    license = lib.licenses.asl20;
```
