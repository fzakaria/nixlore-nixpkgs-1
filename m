From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: revert boot-breaking systemd-boot change
Date: Mon, 11 Nov 2024 22:28:10 +0000
Message-ID: <355290.rc1837270470@nixpkgs.nixlore.dev>
In-Reply-To: <355290.patch.63ce4665b2ce@nixpkgs.nixlore.dev>
References: <355290@nixpkgs.nixlore.dev> <355290.patch.63ce4665b2ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355290#discussion_r1837270470
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -232,6 +232,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0015-tpm2_context_init-fix-driver-name-checking.patch
>      ./0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch
>      ./0017-meson.build-do-not-create-systemdstatedir.patch
> +    ./0019-Revert-boot-Make-initrd_prepare-semantically-equival.patch

Should this only apply for aarch64? Or is it possible for x86 and other architectures EFI support could be affected?
