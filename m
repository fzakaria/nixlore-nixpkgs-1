From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gradio: 4.44.1 -> 5.1.0
Date: Sat, 26 Oct 2024 08:31:20 +0000
Message-ID: <349625.rc1817715800@nixpkgs.nixlore.dev>
In-Reply-To: <349625.patch.d131ae75a50c@nixpkgs.nixlore.dev>
References: <349625@nixpkgs.nixlore.dev> <349625.patch.d131ae75a50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349625#discussion_r1817715800
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -64,15 +64,15 @@
>  
>  buildPythonPackage rec {
>    pname = "gradio";
> -  version = "4.44.1";
> +  version = "5.1.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
