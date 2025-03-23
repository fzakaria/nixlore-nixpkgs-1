From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-kcl: init at 0.9.0
Date: Sun, 23 Mar 2025 11:02:43 +0000
Message-ID: <391282.rc2009078906@nixpkgs.nixlore.dev>
In-Reply-To: <391282.patch.56844f9ee6d1@nixpkgs.nixlore.dev>
References: <391282@nixpkgs.nixlore.dev> <391282.patch.56844f9ee6d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391282#discussion_r2009078906
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-kcl/package.nix b/pkgs/by-name/ku/kubectl-kcl/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  versionCheckProgramArg = [ "version" ];
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Kubectl KCL Plugin";

```suggestion
    description = "Work with Kubernetes manifests using the KCL programming language";
```
description should not just be the package name.
