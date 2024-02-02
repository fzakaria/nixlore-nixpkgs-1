From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.36.0 -> 1.37.0
Date: Fri, 02 Feb 2024 03:20:49 +0000
Message-ID: <285337.rc1475474998@nixpkgs.nixlore.dev>
In-Reply-To: <285337.patch.2320b8d0eef4@nixpkgs.nixlore.dev>
References: <285337@nixpkgs.nixlore.dev> <285337.patch.2320b8d0eef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285337#discussion_r1475474998
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
> @@ -19,7 +19,7 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "komikku";
> -  version = "1.36.0";
> +  version = "1.37.0";

```suggestion
  version = "1.37.1";
```
