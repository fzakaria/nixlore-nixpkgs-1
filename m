From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-conventional-commits: init at 2.7.2
Date: Fri, 21 Feb 2025 11:53:35 +0000
Message-ID: <373930.rc1965358085@nixpkgs.nixlore.dev>
In-Reply-To: <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
References: <373930@nixpkgs.nixlore.dev> <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373930#discussion_r1965358085
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-conventional-commits/package.nix b/pkgs/by-name/gi/git-conventional-commits/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  npmDepsHash = "sha256-8kf0Wx2YTjZDswFaLJzbxf4Tpjd3h47msOvU+JSBpWE=";
> +
> +  dontNpmBuild = true;
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];

```suggestion
  ];
  versionCheckProgramArg = [ "--version" ];
```
