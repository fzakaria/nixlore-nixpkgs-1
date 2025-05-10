From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsnip: init at 0.1.1
Date: Sat, 10 May 2025 22:29:32 +0000
Message-ID: <405966.rc2083301611@nixpkgs.nixlore.dev>
In-Reply-To: <405966.patch.e328459f0252@nixpkgs.nixlore.dev>
References: <405966@nixpkgs.nixlore.dev> <405966.patch.e328459f0252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405966#discussion_r2083301611
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitsnip/package.nix b/pkgs/by-name/gi/gitsnip/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "version";
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = " A CLI tool to download specific folders from a git repository";

```suggestion
    description = "CLI tool to download specific folders from a git repository";
```
