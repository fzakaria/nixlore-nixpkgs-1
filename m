From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-table-*: fix meta.description
Date: Sun, 25 May 2025 16:25:27 +0000
Message-ID: <410772.rc2106246893@nixpkgs.nixlore.dev>
In-Reply-To: <410772.patch.81d29aecb9b1@nixpkgs.nixlore.dev>
References: <410772@nixpkgs.nixlore.dev> <410772.patch.81d29aecb9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410772#discussion_r2106246893
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd-table-redis/package.nix b/pkgs/by-name/op/opensmtpd-table-redis/package.nix
> @@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      homepage = "https://www.opensmtpd.org/";
> -    description = "ldap table for the OpenSMTPD mail server";
> +    description = "redis tables for the OpenSMTPD mail server";

```suggestion
    description = "Redis tables for the OpenSMTPD mail server";
```

To make it consistent with all the other cases.
