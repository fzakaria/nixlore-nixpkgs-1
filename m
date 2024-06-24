From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.crosvm: fix build
Date: Mon, 24 Jun 2024 11:36:54 +0000
Message-ID: <322149.rc1650883170@nixpkgs.nixlore.dev>
In-Reply-To: <322149.patch.4935f0df699f@nixpkgs.nixlore.dev>
References: <322149@nixpkgs.nixlore.dev> <322149.patch.4935f0df699f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322149#discussion_r1650883170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
> @@ -14,6 +14,15 @@ rustPlatform.buildRustPackage rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    (fetchpatch {

see https://chromium.googlesource.com/chromiumos/platform/crosvm/+/128e591037c0be0362ed814d0b5583aa65ff09e1%5E%21/
