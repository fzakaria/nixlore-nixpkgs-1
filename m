From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc1541: 4.1 -> unstable-2024-02-29
Date: Sun, 02 Mar 2025 14:19:40 +0000
Message-ID: <365193.rc1976639604@nixpkgs.nixlore.dev>
In-Reply-To: <365193.patch.0a31a79c31c6@nixpkgs.nixlore.dev>
References: <365193@nixpkgs.nixlore.dev> <365193.patch.0a31a79c31c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365193#discussion_r1976639604
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc1541/package.nix b/pkgs/by-name/cc/cc1541/package.nix
> @@ -7,13 +7,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "cc1541";
> -  version = "4.1";
> +  version = "unstable-2024-02-29";

```suggestion
  version = "4.2-unstable-2024-02-29";
```
