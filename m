From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mariadb: add missing propagated build input
Date: Fri, 07 Feb 2025 10:52:36 +0000
Message-ID: <379580.rc1946343279@nixpkgs.nixlore.dev>
In-Reply-To: <379580.patch.358c45a3852c@nixpkgs.nixlore.dev>
References: <379580@nixpkgs.nixlore.dev> <379580.patch.358c45a3852c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379580#discussion_r1946343279
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
> @@ -29,6 +30,10 @@ buildPythonPackage rec {
>  
>    buildInputs = [ libmysqlclient ];
>  
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
