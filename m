From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efivar: 38 -> 39
Date: Wed, 03 Apr 2024 17:53:37 +0000
Message-ID: <295673.rc1550212911@nixpkgs.nixlore.dev>
In-Reply-To: <295673.patch.3f23d3c92d1c@nixpkgs.nixlore.dev>
References: <295673@nixpkgs.nixlore.dev> <295673.patch.3f23d3c92d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295673#discussion_r1550212911
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/efivar/default.nix b/pkgs/tools/system/efivar/default.nix
> @@ -2,42 +2,17 @@
> [...]
> -      url = "https://github.com/rhboot/efivar/commit/cece3ffd5be2f8641eb694513f2b73e5eb97ffd3.patch";
> -      sha256 = "7/E0gboU0A45/BY6jGPLuvds6qKtNjzpgKgdNTaVaZQ=";
> -    })
> -
> -    # Fix build against gcc-13: https://github.com/rhboot/efivar/pull/242
> -    (fetchpatch {
> -      name = "gcc-13.patch";
> -      url = "https://github.com/rhboot/efivar/commit/52fece47d4f3ebd588bd85598bfc7a0142365f7e.patch";

I confirmed all 4 patches are present in the 39 release. The first three with the same commit hashes, the last one here:

https://github.com/rhboot/efivar/commit/04caa26a6517e7f3adfa3ebe5d79e028d7c45221
