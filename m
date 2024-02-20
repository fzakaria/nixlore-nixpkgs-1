From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samdump2: init at 3.0.0
Date: Tue, 20 Feb 2024 20:09:28 +0000
Message-ID: <290251.rc1496428315@nixpkgs.nixlore.dev>
In-Reply-To: <290251.patch.c1eb929a3b60@nixpkgs.nixlore.dev>
References: <290251@nixpkgs.nixlore.dev> <290251.patch.c1eb929a3b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290251#discussion_r1496428315
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samdump2/package.nix b/pkgs/by-name/sa/samdump2/package.nix
> @@ -0,0 +1,71 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, fetchpatch
> +, openssl
> +, pkg-config
> +, coreutils

```suggestion
, which
```
