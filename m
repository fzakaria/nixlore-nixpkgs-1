From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Thu, 16 Nov 2023 15:07:01 +0000
Message-ID: <266467.rc1395864994@nixpkgs.nixlore.dev>
In-Reply-To: <266467.patch.1a06b7f1290c@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.patch.1a06b7f1290c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1395864994
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    check = self.overridePythonAttrs (_: { doCheck = true; });
> +  };
> +
> +  pythonImportsCheck = [ "orbax.checkpoint" ];
> +
> +  meta = with lib; {
> +    description = "Orbax Checkpoint";
> +    homepage = "https://pypi.org/project/orbax-checkpoint";

```suggestion
    homepage = "https://pypi.org/project/orbax-checkpoint";
    changelog = "https://github.com/google/orbax/blob/main/checkpoint/CHANGELOG.md";
```
