From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Fri, 28 Jun 2024 08:36:54 +0000
Message-ID: <320328.rc1658358823@nixpkgs.nixlore.dev>
In-Reply-To: <320328.patch.4846c7a5f20a@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev> <320328.patch.4846c7a5f20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#discussion_r1658358823
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/linux.nix b/pkgs/applications/misc/snowsql/linux.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  stdenv,

Given that this package isn't built, but rather installs from a pre-built binary use of stdenvNoCC is likely preferable.
```suggestion
  stdenvNoCC,
```
