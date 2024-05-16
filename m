From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miracode: init at 1.0
Date: Thu, 16 May 2024 08:31:00 +0000
Message-ID: <311743.rc1602869121@nixpkgs.nixlore.dev>
In-Reply-To: <311743.patch.7db4467e36a1@nixpkgs.nixlore.dev>
References: <311743@nixpkgs.nixlore.dev> <311743.patch.7db4467e36a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311743#discussion_r1602869121
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miracode/package.nix b/pkgs/by-name/mi/miracode/package.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, lib, fetchurl }:
> +
> +let
> +  version = "1.0";
> +in
> +stdenv.mkDerivation {

```suggestion
stdenvNoCC.mkDerivation {
```
