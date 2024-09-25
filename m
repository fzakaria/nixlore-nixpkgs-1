From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yutto: 2.0.0-beta.40 -> 2.0.0-beta.43
Date: Wed, 25 Sep 2024 13:10:04 +0000
Message-ID: <341333.rc1775202574@nixpkgs.nixlore.dev>
In-Reply-To: <341333.patch.b1aac690ed0d@nixpkgs.nixlore.dev>
References: <341333@nixpkgs.nixlore.dev> <341333.patch.b1aac690ed0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341333#discussion_r1775202574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yutto/package.nix b/pkgs/by-name/yu/yutto/package.nix
> @@ -8,21 +8,22 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "yutto";
> -  version = "2.0.0-beta.40";
> +  version = "2.0.0-beta.42";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
