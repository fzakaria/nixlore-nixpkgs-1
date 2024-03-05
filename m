From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Tue, 05 Mar 2024 10:48:43 +0000
Message-ID: <293326.rc1512616973@nixpkgs.nixlore.dev>
In-Reply-To: <293326.patch.a080ce59f0bf@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev> <293326.patch.a080ce59f0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#discussion_r1512616973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  makeWrapper,
> +  dotnet-sdk_8,
> +  ...

```suggestion
```
