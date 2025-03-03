From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yutto: 2.0.0 -> 2.0.1
Date: Mon, 03 Mar 2025 13:28:07 +0000
Message-ID: <383260.rc1977518358@nixpkgs.nixlore.dev>
In-Reply-To: <383260.patch.e5bf766db7f3@nixpkgs.nixlore.dev>
References: <383260@nixpkgs.nixlore.dev> <383260.patch.e5bf766db7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383260#discussion_r1977518358
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yutto/package.nix b/pkgs/by-name/yu/yutto/package.nix
> @@ -8,7 +8,7 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "yutto";
> -  version = "2.0.0";
> +  version = "2.0.1";
>    pyproject = true;
>  
>    disabled = python3Packages.pythonOlder "3.9";

```suggestion
```
This can be removed actually.
