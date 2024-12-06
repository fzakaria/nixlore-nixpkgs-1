From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copacetic: init at 0.9.0
Date: Fri, 06 Dec 2024 01:02:15 +0000
Message-ID: <357407.rc1872412539@nixpkgs.nixlore.dev>
In-Reply-To: <357407.patch.08239ae70716@nixpkgs.nixlore.dev>
References: <357407@nixpkgs.nixlore.dev> <357407.patch.08239ae70716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357407#discussion_r1872412539
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copacetic/package.nix b/pkgs/by-name/co/copacetic/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
> +  versionCheckProgramArg = "--version";

Unneeded?
```suggestion
```
