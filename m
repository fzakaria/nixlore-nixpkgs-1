From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Mon, 08 Apr 2024 12:09:33 +0000
Message-ID: <299429.rc1555712580@nixpkgs.nixlore.dev>
In-Reply-To: <299429.patch.70cabcb4d5f8@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.patch.70cabcb4d5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1555712580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -1,53 +1,84 @@
> [...]
> +,
>  }:
>  
>  python.pkgs.buildPythonApplication rec {
>    pname = "sbomnix";
> -  version = "1.4.5";
> +  version = "1.6.1";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
