From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 13 Jul 2024 19:55:30 +0000
Message-ID: <307068.rc1676928198@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.2328731ad041@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.2328731ad041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676928198
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -226,6 +230,19 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0015-tpm2_context_init-fix-driver-name-checking.patch
>      ./0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch
>      ./0017-meson.build-do-not-create-systemdstatedir.patch
> +
> +    # https://github.com/systemd/systemd/pull/33258

- https://github.com/systemd/systemd/pull/33258
