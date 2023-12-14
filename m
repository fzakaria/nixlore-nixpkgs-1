From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.1.3 -> 8.2.0
Date: Thu, 14 Dec 2023 09:44:48 +0000
Message-ID: <267666.rc1426478986@nixpkgs.nixlore.dev>
In-Reply-To: <267666.patch.8a40b7cb4b9a@nixpkgs.nixlore.dev>
References: <267666@nixpkgs.nixlore.dev> <267666.patch.8a40b7cb4b9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267666#discussion_r1426478986
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -53,19 +54,19 @@ stdenv.mkDerivation (finalAttrs: {
>      + lib.optionalString hostCpuOnly "-host-cpu-only"
>      + lib.optionalString nixosTestRunner "-for-vm-tests"
>      + lib.optionalString toolsOnly "-utils";
> -  version = "8.1.3";
> +  version = "8.2.0-rc3";
>  
>    src = fetchurl {

would there be a tangible advantage when using the GitHub mirror at https://github.com/qemu/qemu, and switching to `fetchFromGitHub` ?
