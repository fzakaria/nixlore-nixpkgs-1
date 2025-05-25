From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-table-*: fix meta.description
Date: Sun, 25 May 2025 16:25:54 +0000
Message-ID: <410772.rc2106247051@nixpkgs.nixlore.dev>
In-Reply-To: <410772.patch.81d29aecb9b1@nixpkgs.nixlore.dev>
References: <410772@nixpkgs.nixlore.dev> <410772.patch.81d29aecb9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410772#discussion_r2106247051
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd-table-sqlite/package.nix b/pkgs/by-name/op/opensmtpd-table-sqlite/package.nix
> @@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      homepage = "https://www.opensmtpd.org/";
> -    description = "ldap table for the OpenSMTPD mail server";
> +    description = "sqlite tables for the OpenSMTPD mail server";

```suggestion
    description = "SQLite tables for the OpenSMTPD mail server";
```
