From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.charliermarsh.ruff: 2023.60.0 -> 2024.4.0
Date: Sat, 17 Feb 2024 20:03:14 +0000
Message-ID: <283794.rc1493396591@nixpkgs.nixlore.dev>
In-Reply-To: <283794.patch.2c3ea631119f@nixpkgs.nixlore.dev>
References: <283794@nixpkgs.nixlore.dev> <283794.patch.2c3ea631119f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283794#discussion_r1493396591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -753,18 +753,36 @@ let
> [...]
> +            };
> +            "aarch64-linux" = {
> +              arch = "linux-arm64";
> +              sha256 = "1j1xlvbg3nrfmdd9zm6kywwicdwdkrq0si86lcndaii8m7sj5pfp";
> +            };
> +            "aarch64-darwin" = {
> +              arch = "darwin-arm64";
> +              sha256 = "746a481c28677eb41bc51643ba8022e229a04adcb23ddc5dbd34379649cc62ed";

```suggestion
              sha256 = "sha256-tElX4C0I5AmpxSHMtqOsxSAUImD1tqArB5fnvhw4LFc=";
```
