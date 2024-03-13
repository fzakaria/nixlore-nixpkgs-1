From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.25.4 -> 2.22.3
Date: Wed, 13 Mar 2024 13:32:15 +0000
Message-ID: <295098.rc1523269013@nixpkgs.nixlore.dev>
In-Reply-To: <295098.patch.c2b1adb98464@nixpkgs.nixlore.dev>
References: <295098@nixpkgs.nixlore.dev> <295098.patch.c2b1adb98464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295098#discussion_r1523269013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
> @@ -1,136 +1,115 @@
> [...]
> +          arch = "darwin-arm64";
> +          sha256 = "sha256-sMHJk39wOoTBcLvb4NFLNv56VzOeAaLjV9vG4qUJSR0=";
> +          binaries =
> +            darwinBins
> +            ++ [
> +              ".debugger/arm64/vsdbg-ui"
> +              ".debugger/arm64/vsdbg"
> +            ];

```suggestion
          binaries = darwinBins ++ [
            ".debugger/arm64/vsdbg-ui"
            ".debugger/arm64/vsdbg"
          ];
```
