From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: 1.6 -> 1.7
Date: Sat, 07 Jun 2025 19:05:58 +0000
Message-ID: <414593.rc2134081682@nixpkgs.nixlore.dev>
In-Reply-To: <414593.patch.2c8348cc4abf@nixpkgs.nixlore.dev>
References: <414593@nixpkgs.nixlore.dev> <414593.patch.2c8348cc4abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414593#discussion_r2134081682
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
> @@ -12,11 +12,11 @@
>  
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
