From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mud: init at 1.0.1
Date: Mon, 28 Oct 2024 21:21:33 +0000
Message-ID: <350895.rc1819780815@nixpkgs.nixlore.dev>
In-Reply-To: <350895.r2400256010@nixpkgs.nixlore.dev>
References: <350895@nixpkgs.nixlore.dev> <350895.r2400256010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350895#discussion_r1819780815
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mud-git/package.nix b/pkgs/by-name/mu/mud-git/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  meta = {
> +    description = "Mud is a multi-directory git runner which allows you to run git commands in a multiple repositories";

```suggestion
    description = "multi-directory git runner which allows you to run git commands in a multiple repositories";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
