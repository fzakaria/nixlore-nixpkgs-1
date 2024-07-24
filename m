From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: 1.13.1 -> 1.14.0
Date: Wed, 24 Jul 2024 17:27:25 +0000
Message-ID: <329691.rc1690184095@nixpkgs.nixlore.dev>
In-Reply-To: <329691.patch.3b3ed6c66909@nixpkgs.nixlore.dev>
References: <329691@nixpkgs.nixlore.dev> <329691.patch.3b3ed6c66909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329691#discussion_r1690184095
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/multipass/default.nix b/pkgs/tools/virtualization/multipass/default.nix
> @@ -60,6 +62,8 @@ stdenv.mkDerivation {
>      ./lxd_socket_path.patch
>      ./cmake_no_fetch.patch
>      ./cmake_warning.patch
> +    ./vcpkg_no_install.patch
> +    ./test_unreachable_call.patch

Maybe a little explanation on what are these patches doing and if they need to be removed at the next bump.
(I know that other patches in the list doesn't have that... sadly)
