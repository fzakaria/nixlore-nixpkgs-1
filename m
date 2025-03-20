From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cpe: replace gpl3Only to lgpl3Only
Date: Thu, 20 Mar 2025 07:43:47 +0000
Message-ID: <391315.rc2004993410@nixpkgs.nixlore.dev>
In-Reply-To: <391315.patch.aaf33fc23a6c@nixpkgs.nixlore.dev>
References: <391315@nixpkgs.nixlore.dev> <391315.patch.aaf33fc23a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391315#discussion_r2004993410
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpe/default.nix b/pkgs/development/python-modules/cpe/default.nix
> @@ -31,7 +31,7 @@ buildPythonPackage rec {
>      changelog = "https://github.com/nilp0inter/cpe/releases/tag/v${version}";
>      description = "Common platform enumeration for python";
>      homepage = "https://github.com/nilp0inter/cpe";
> -    license = lib.licenses.gpl3Only;
> +    license = lib.licenses.lgpl3Only;

The file header looks like [`LGPLv3+`](https://github.com/nilp0inter/cpe/blob/main/cpe/cpe2_3_fs.py#L13-L17) as "..or (at your option) any later version." was not removed.

```suggestion
    license = lib.licenses.lgpl3Plus;
```
