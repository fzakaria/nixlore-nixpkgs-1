From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_Update_git-sync_0-unstable-2024-02-15_=E2=86=92?= =?utf-8?q?_0-unstable-2024-11-30?=
Date: Thu, 13 Feb 2025 00:50:52 +0000
Message-ID: <361820.rc1953612838@nixpkgs.nixlore.dev>
In-Reply-To: <361820.patch.8a3176ac2775@nixpkgs.nixlore.dev>
References: <361820@nixpkgs.nixlore.dev> <361820.patch.8a3176ac2775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361820#discussion_r1953612838
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-sync/package.nix b/pkgs/by-name/gi/git-sync/package.nix
> @@ -1,14 +1,25 @@
> [...]
> +  version = "0-unstable-2024-11-30";
>  
>    src = fetchFromGitHub {
>      owner = "simonthum";
>      repo = "git-sync";
> -    rev = "493b0155fb974b477b6ea623d6e41e13ddad8500";
> -    hash = "sha256-hsq+kpB+akjbFKBeHMsP8ibrtygEG2Yf2QW9vFFIano=";
> +    rev = "1sfwdi1zmg9i40026qcjr5vr10ha958pqxa35g668bl4ky15alxp";

```suggestion
    rev = "7242291edf543ecc1bb9de8f47086bb69a5cb9f7";
```
