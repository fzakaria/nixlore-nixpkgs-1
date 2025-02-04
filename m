From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Tue, 04 Feb 2025 22:05:44 +0000
Message-ID: <372979.rc1941963116@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.c581c71cb8a1@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.c581c71cb8a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1941963116
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -241,9 +241,11 @@ stdenv.mkDerivation (finalAttrs: {
>        ./0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch
>        ./0017-meson.build-do-not-create-systemdstatedir.patch
>        ./0018-Revert-bootctl-update-list-remove-all-instances-of-s.patch # https://github.com/systemd/systemd/issues/33392
> +      ./0019-meson-Don-t-link-ssh-dropins.patch

Could you briefly explain the reason for this patch in a comment or such? Why do we deviate from upstream here?
