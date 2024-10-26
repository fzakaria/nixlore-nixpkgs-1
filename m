From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gradio: 4.44.1 -> 5.1.0
Date: Sat, 26 Oct 2024 08:30:47 +0000
Message-ID: <349625.rc1817715683@nixpkgs.nixlore.dev>
In-Reply-To: <349625.patch.bac107097b89@nixpkgs.nixlore.dev>
References: <349625@nixpkgs.nixlore.dev> <349625.patch.bac107097b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349625#discussion_r1817715683
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio-pdf/default.nix b/pkgs/development/python-modules/gradio-pdf/default.nix
> @@ -11,16 +11,16 @@
>  
>  buildPythonPackage rec {
>    pname = "gradio-pdf";
> -  version = "0.0.15";
> +  version = "0.0.17";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
