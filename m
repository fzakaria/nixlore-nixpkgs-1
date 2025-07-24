From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.netbox-attachments: 7.2.0 -> 8.0.4
Date: Thu, 24 Jul 2025 23:17:58 +0000
Message-ID: <408776.rc2229787656@nixpkgs.nixlore.dev>
In-Reply-To: <408776@nixpkgs.nixlore.dev>
References: <408776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408776#discussion_r2229787656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-attachments/default.nix b/pkgs/development/python-modules/netbox-attachments/default.nix
> @@ -8,7 +8,7 @@
>  }:
>  buildPythonPackage rec {
>    pname = "netbox-attachments";
> -  version = "7.2.0";
> +  version = "8.0.4";
>    pyproject = true;
>  
>    disabled = pythonAtLeast "3.13";

```suggestion
```
