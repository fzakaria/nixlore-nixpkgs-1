From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awslogs: 0.14.0 -> 0.15.0
Date: Tue, 21 May 2024 14:06:50 +0000
Message-ID: <313396.rc1608400879@nixpkgs.nixlore.dev>
In-Reply-To: <313396.patch.6360b911311e@nixpkgs.nixlore.dev>
References: <313396@nixpkgs.nixlore.dev> <313396.patch.6360b911311e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313396#discussion_r1608400879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awslogs/default.nix b/pkgs/tools/admin/awslogs/default.nix
> @@ -1,21 +1,21 @@
> [...]
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python312.pkgs.buildPythonApplication rec {
>    pname = "awslogs";
> -  version = "0.14.0";
> +  version = "0.15.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
That the new and prefered way and we need to add setuptools to nativeBuildInputs
