From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picosnitch: 1.0.1 -> 1.0.3
Date: Tue, 23 Jan 2024 09:48:00 +0000
Message-ID: <278355.rc1463000428@nixpkgs.nixlore.dev>
In-Reply-To: <278355.patch.575db93887dc@nixpkgs.nixlore.dev>
References: <278355@nixpkgs.nixlore.dev> <278355.patch.575db93887dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278355#discussion_r1463000428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/picosnitch/default.nix b/pkgs/tools/networking/picosnitch/default.nix
> @@ -6,11 +6,11 @@
> [...]
>    pname = "picosnitch";
> -  version = "1.0.1";
> +  version = "1.0.3";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "5d427eb46de448e4109f68ed435dd38426df8200aea5bb668639aabe1f0b4580";
> +    sha256 = "78285e91b5c4d8e07529a34a7c3fe606acb6f950ee3cc78bb6c346bc2195b68a";

```suggestion
    hash = "sha256-eChekbXE2OB1KaNKfD/mBqy2+VDuPMeLtsNGvCGVtoo=";
```
