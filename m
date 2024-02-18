From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.charliermarsh.ruff: 2023.60.0 -> 2024.4.0
Date: Sun, 18 Feb 2024 16:50:58 +0000
Message-ID: <283794.rc1493804978@nixpkgs.nixlore.dev>
In-Reply-To: <283794.patch.2c3ea631119f@nixpkgs.nixlore.dev>
References: <283794@nixpkgs.nixlore.dev> <283794.patch.2c3ea631119f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283794#discussion_r1493804978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -787,18 +787,36 @@ let
> [...]
> +            };
> +            "x86_64-darwin" = {
> +              arch = "darwin-x64";
> +              sha256 = "sha256-euvGIlO7931N56R5BWKu3F9nSEoDgf+DXk7Hgl1qSUw=";
> +            };
> +            "aarch64-linux" = {
> +              arch = "linux-arm64";
> +              sha256 = "sha256-190i9akoRtUsowZFDXCejTcWOffT1J9aqy7b8damPcg=";

```suggestion
              sha256 = "sha256-dGpIHChnfrQbxRZDuoAi4imgStyyPdxdvTQ3lknMYu0=";
```
I think you swapped the hashes
