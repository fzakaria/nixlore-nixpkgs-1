From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exe2hex: init at 1.5.2-unstable-2020-04-27
Date: Sat, 24 Feb 2024 11:49:54 +0000
Message-ID: <288126.rc1501416475@nixpkgs.nixlore.dev>
In-Reply-To: <288126.patch.e4391a5d29aa@nixpkgs.nixlore.dev>
References: <288126@nixpkgs.nixlore.dev> <288126.patch.e4391a5d29aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288126#discussion_r1501416475
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exe2hex/package.nix b/pkgs/by-name/ex/exe2hex/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +, makeWrapper
> +, expect
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "exe2hex";
> +  version = "1.5.2-unstable-2020-04-27";
> +  format = "other";

```suggestion
  pyproject = false;
```
