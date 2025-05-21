From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Wed, 21 May 2025 17:42:34 +0000
Message-ID: <404891.rc2100842460@nixpkgs.nixlore.dev>
In-Reply-To: <404891.patch.3c20fdf1f837@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.patch.3c20fdf1f837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2100842460
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "version" ];
> +
> +  meta = {
> +    description = "OpenCloud gives you a secure and private way to store, access, and share your files.";
> +    homepage = "https://github.com/opencloud-eu/opencloud";
> +    changelog = "https://github.com/opencloud-eu/opencloud/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/opencloud-eu/opencloud/blob/${src.tag}/CHANGELOG.md";
```
