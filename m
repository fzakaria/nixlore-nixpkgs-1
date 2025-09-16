From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: 6.58 -> 7.21.01
Date: Tue, 16 Sep 2025 09:44:03 +0000
Message-ID: <369799.rc2351717041@nixpkgs.nixlore.dev>
In-Reply-To: <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
References: <369799@nixpkgs.nixlore.dev> <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369799#discussion_r2351717041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
> @@ -41,35 +49,25 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      description = "Command line management for Google Workspace";
>      mainProgram = "gam";
>      homepage = "https://github.com/GAM-team/GAM/wiki";
>      changelog = "https://github.com/GAM-team/GAM/releases/tag/v${version}";
> -    license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ thanegill ];
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ thanegill ];

```suggestion
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ thanegill ];
```
