From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mysql-shell-innovation: 8.4.0 -> 9.0.0,mysql-shell_8: init at 8.4.1,mysql-shell: point to mysql-shell_8
Date: Sun, 07 Jul 2024 14:45:00 +0000
Message-ID: <324270.rc1667708679@nixpkgs.nixlore.dev>
In-Reply-To: <324270.patch.5ba8d3a083a9@nixpkgs.nixlore.dev>
References: <324270@nixpkgs.nixlore.dev> <324270.patch.5ba8d3a083a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324270#discussion_r1667708679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/innovation.nix b/pkgs/development/tools/mysql-shell/innovation.nix
> @@ -58,6 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
>      mv mysql-${mysqlServerVersion} mysql
>    '';
>  
> +  patches = lib.optionals stdenv.isDarwin [

```suggestion
  patches = [
```
