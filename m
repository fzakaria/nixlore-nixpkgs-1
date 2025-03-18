From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_psi-plus:_1.5.1653_=E2=86=92_1.5.2072?=
Date: Tue, 18 Mar 2025 03:14:20 +0000
Message-ID: <390708.rc2000103796@nixpkgs.nixlore.dev>
In-Reply-To: <390708@nixpkgs.nixlore.dev>
References: <390708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390708#discussion_r2000103796
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -85,6 +76,8 @@ mkDerivation rec {
>        libgpg-error
>        libsignal-protocol-c
>        usrsctp
> +      qtkeychain
> +      libomemo-c

> Change build dependency from libsignal-protocol-c to libomemo
