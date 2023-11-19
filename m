From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simp_le: 0.17.0 -> 0.20.0
Date: Sun, 19 Nov 2023 14:31:19 +0000
Message-ID: <266533.rc1398411940@nixpkgs.nixlore.dev>
In-Reply-To: <266533.patch.dcbf69fd20b6@nixpkgs.nixlore.dev>
References: <266533@nixpkgs.nixlore.dev> <266533.patch.dcbf69fd20b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266533#discussion_r1398411940
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "simp_le-client";
> -  version = "0.17.0";
> +  version = "0.20.0";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0m1jynar4calaffp2zdxr5yy9vnhw2qf2hsfxwzfwf8fqb5h7bjb";
> +    sha256 = "sha256-p6+OF8MuAzcdTV4/CvZpjGaOrg7xcNuEddk7yC2sXIE=";

```suggestion
    hash = "sha256-p6+OF8MuAzcdTV4/CvZpjGaOrg7xcNuEddk7yC2sXIE=";
```
