From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs-replicate: 3.2.6 -> 3.2.7
Date: Mon, 12 Feb 2024 20:22:37 +0000
Message-ID: <288338.rc1486728878@nixpkgs.nixlore.dev>
In-Reply-To: <288338.patch.94cce5766408@nixpkgs.nixlore.dev>
References: <288338@nixpkgs.nixlore.dev> <288338.patch.94cce5766408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288338#discussion_r1486728878
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
> @@ -11,12 +11,12 @@
>  
>  buildPythonApplication rec {
>    pname = "zfs_replicate";
> -  version = "3.2.6";
> +  version = "3.2.7";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
