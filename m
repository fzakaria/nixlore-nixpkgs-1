From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt-glib: adjust description
Date: Mon, 10 Mar 2025 16:49:27 +0000
Message-ID: <388682.rc1987674647@nixpkgs.nixlore.dev>
In-Reply-To: <388682.patch.c01103aa9e00@nixpkgs.nixlore.dev>
References: <388682@nixpkgs.nixlore.dev> <388682.patch.c01103aa9e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388682#discussion_r1987674647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvirt-glib/package.nix b/pkgs/by-name/li/libvirt-glib/package.nix
> @@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with lib; {
> -    description = "Library for working with virtual machines";
> +    description = "wrapper library of libvirt for glib-based applications";

```suggestion
    description = "Wrapper library of libvirt for glib-based applications";
```
