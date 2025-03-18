From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zvm: init at 0.8.5
Date: Tue, 18 Mar 2025 06:46:10 +0000
Message-ID: <389418.rc2000318973@nixpkgs.nixlore.dev>
In-Reply-To: <389418.patch.c14d5036e0f7@nixpkgs.nixlore.dev>
References: <389418@nixpkgs.nixlore.dev> <389418.patch.c14d5036e0f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389418#discussion_r2000318973
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zv/zvm/package.nix b/pkgs/by-name/zv/zvm/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-1m/sNthkT2+qOMGLqXFtoY2F7aFeq5xzENFIEXhp+Z8=";
> +  };
> +
> +  vendorHash = "sha256-QiE+aqiesygClFvdjIlyaRiC1I3qybCPuMxt/3HQUyA=";
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
```
