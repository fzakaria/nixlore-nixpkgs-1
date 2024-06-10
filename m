From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: add `security.pam.package` option
Date: Mon, 10 Jun 2024 22:26:48 +0000
Message-ID: <314791.rc1633910311@nixpkgs.nixlore.dev>
In-Reply-To: <314791.patch.7306423158ba@nixpkgs.nixlore.dev>
References: <314791@nixpkgs.nixlore.dev> <314791.patch.7306423158ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314791#discussion_r1633910311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -958,6 +959,8 @@ in
>  
>    options = {
>  
> +    security.pam.package = mkPackageOption pkgs.pam "pam" { };

```suggestion
    security.pam.package = mkPackageOption pkgs "pam" { };
```
