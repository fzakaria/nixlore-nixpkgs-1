From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Mon, 07 Jul 2025 15:56:54 +0000
Message-ID: <421313.rc2190475098@nixpkgs.nixlore.dev>
In-Reply-To: <421313.patch.78df1ee0356c@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev> <421313.patch.78df1ee0356c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#discussion_r2190475098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15786,6 +15786,8 @@ self: super: with self; {
>  
>    ruamel-yaml-string = callPackage ../development/python-modules/ruamel-yaml-string { };
>  
> +  ruamel-yaml_0_17_21 = callPackage ../development/python-modules/ruamel-yaml/version_0_17_21.nix { };

```suggestion
  ruamel-yaml_0_17_21 = callPackage ../development/python-modules/ruamel-yaml/0_17_21.nix { };
```
We are tracking the minor version here, so we don't need to be overly specific about the patch version.
