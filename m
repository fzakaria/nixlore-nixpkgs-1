From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Thu, 21 Dec 2023 10:54:43 +0000
Message-ID: <272997.rc1433911160@nixpkgs.nixlore.dev>
In-Reply-To: <272997.patch.d3ecf9002efc@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.patch.d3ecf9002efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1433911160
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -617,7 +617,9 @@ with pkgs;
>  
>    dec-decode = callPackage ../development/tools/dec-decode { };
>  
> -  dnf4 =  with python3Packages; toPythonApplication dnf4;
> +  dnf-plugins-core =  with python3Packages; toPythonApplication dnf-plugins-core;

```suggestion
  dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
```
