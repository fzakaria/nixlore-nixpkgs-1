From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2024.08 -> 2024.11
Date: Sat, 14 Sep 2024 22:29:14 +0000
Message-ID: <341510.rc1759872306@nixpkgs.nixlore.dev>
In-Reply-To: <341510.patch.d24f0136ee8e@nixpkgs.nixlore.dev>
References: <341510@nixpkgs.nixlore.dev> <341510.patch.d24f0136ee8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341510#discussion_r1759872306
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
> @@ -43,6 +44,7 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs =
>      [
> +      alsa-lib.dev

.dev should be used by default here. See: https://github.com/NixOS/nixpkgs/blob/c59414d3bb6630300418fac44e201ca638863aaf/pkgs/stdenv/generic/make-derivation.nix#L304-L331

```suggestion
      alsa-lib
```
