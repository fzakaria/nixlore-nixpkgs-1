From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Fri, 28 Jun 2024 01:37:01 +0000
Message-ID: <303924.rc1658008350@nixpkgs.nixlore.dev>
In-Reply-To: <303924.patch.ac249b87aec0@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev> <303924.patch.ac249b87aec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#discussion_r1658008350
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,64 @@
> +{ stdenv, fetchurl, pkgs, lib, alsa-lib }:

```suggestion
{ stdenv, fetchurl, lib, alsa-lib }:
```
Definitely don't pass `pkgs` in; pass in the dependencies individually.
