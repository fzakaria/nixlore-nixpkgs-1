From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msbuild-project-tools-server: init at 0.6.6
Date: Wed, 05 Feb 2025 14:13:06 +0000
Message-ID: <365664.rc1943018523@nixpkgs.nixlore.dev>
In-Reply-To: <365664.patch.4bfbc0c67e39@nixpkgs.nixlore.dev>
References: <365664@nixpkgs.nixlore.dev> <365664.patch.4bfbc0c67e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365664#discussion_r1943018523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msbuild-project-tools-server/package.nix b/pkgs/by-name/ms/msbuild-project-tools-server/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    inherit owner repo;
> +    rev = "v${version}";
> +    hash = "sha256-dhE94gnH8s758a9JmdMXV2/7nzm4JD6mcVaq75NRXLQ=";
> +  };
> +
> +  nugetDeps = ./deps.nix;
> +  projectFile = "src/LanguageServer/LanguageServer.csproj";
> +  inherit dotnet-sdk;

```suggestion
  dotnet-sdk = dotnetCorePackages.sdk_8_0_1xx;
```
