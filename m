From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql84: 8.4.3 -> 8.4.4
Date: Thu, 30 Jan 2025 07:10:37 +0000
Message-ID: <373514.rc1935105476@nixpkgs.nixlore.dev>
In-Reply-To: <373514.patch.666b0df40984@nixpkgs.nixlore.dev>
References: <373514@nixpkgs.nixlore.dev> <373514.patch.666b0df40984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373514#discussion_r1935105476
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mysql84/package.nix b/pkgs/by-name/my/mysql84/package.nix
> @@ -2,6 +2,8 @@
>    lib,
>    stdenv,
>    fetchurl,
> +  fetchpatch,
> +  substitute,

```suggestion
```
