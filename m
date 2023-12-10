From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Sun, 10 Dec 2023 20:37:29 +0000
Message-ID: <272997.rc1421812607@nixpkgs.nixlore.dev>
In-Reply-To: <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1421812607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3243,7 +3243,9 @@ self: super: with self; {
>  
>    dnachisel = callPackage ../development/python-modules/dnachisel { };
>  
> -  dnf4 = callPackage ../development/python-modules/dnf4 { };
> +  dnf-plugins-core = callPackage ../development/python-modules/dnf-plugins-core { };
> +
> +  dnf4-unwrapped = callPackage ../development/python-modules/dnf4 { };

```suggestion
  dnf4 = callPackage ../development/python-modules/dnf4 { };
```
we don't need to rename this
