From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libguestfs: 1.54.0 -> 1.54.1
Date: Thu, 27 Feb 2025 12:11:19 +0000
Message-ID: <385519.rc1973458415@nixpkgs.nixlore.dev>
In-Reply-To: <385519.patch.9600480a2f12@nixpkgs.nixlore.dev>
References: <385519@nixpkgs.nixlore.dev> <385519.patch.9600480a2f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385519#discussion_r1973458415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
> @@ -48,11 +48,11 @@ assert appliance == null || lib.isDerivation appliance;
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "libguestfs";

```suggestion
```
