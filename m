From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-language-server: init at 18.2.0
Date: Fri, 04 Oct 2024 22:22:39 +0000
Message-ID: <343326.rc1788384746@nixpkgs.nixlore.dev>
In-Reply-To: <343326.patch.c8f25c60d8f5@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev> <343326.patch.c8f25c60d8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326#discussion_r1788384746
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  meta = {
> +    description = "lsp for angular completions, AOT diagnostic, quick info and go to definitions";
> +    homepage = "https://github.com/angular/vscode-ng-language-service";
> +    changelog = "https://github.com/angular/vscode-ng-language-service/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/angular/vscode-ng-language-service/blob/${src.rev}/CHANGELOG.md";
```
