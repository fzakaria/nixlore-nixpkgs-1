From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.tensorpotential: init at 0.5.1
Date: Sat, 09 Aug 2025 03:48:22 +0000
Message-ID: <420514.rc2264428821@nixpkgs.nixlore.dev>
In-Reply-To: <420514.patch.27ec9fc687d7@nixpkgs.nixlore.dev>
References: <420514@nixpkgs.nixlore.dev> <420514.patch.27ec9fc687d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420514#discussion_r2264428821
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorpotential/default.nix b/pkgs/development/python-modules/tensorpotential/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "GRACE models and gracemaker (as implemented in TensorPotential package)";
> +    homepage = "https://github.com/ICAMS/grace-tensorpotential";
> +    changelog = "https://github.com/ICAMS/grace-tensorpotential/releases/tag/${version}";
> +    license = with licenses; [ gpl2Only ];
> +    maintainers = with maintainers; [ sh4k0 ];
> +  };

```suggestion
  meta = {
    description = "GRACE models and gracemaker (as implemented in TensorPotential package)";
    homepage = "https://github.com/ICAMS/grace-tensorpotential";
    changelog = "https://github.com/ICAMS/grace-tensorpotential/releases/tag/${version}";
    license = with lib.licenses; [ gpl2Only ];
    maintainers = with lib.maintainers; [ sh4k0 ];
  };
```
