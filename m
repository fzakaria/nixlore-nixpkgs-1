From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_knxd:_0.14.66_=E2=86=92_0.14.71?=
Date: Sun, 22 Dec 2024 17:28:02 +0000
Message-ID: <367334.rc1895002727@nixpkgs.nixlore.dev>
In-Reply-To: <367334.rc1894954109@nixpkgs.nixlore.dev>
References: <367334@nixpkgs.nixlore.dev> <367334.rc1894954109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367334#discussion_r1895002727
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knxd/package.nix b/pkgs/by-name/kn/knxd/package.nix
> @@ -60,11 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  meta = {
>      description = "Advanced router/gateway for KNX";
>      homepage = "https://github.com/knxd/knxd";
> -    license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ sikmir ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ sikmir ];

Is there any consensus on it? Maybe discussed somewhere? Because many reviewers ask to use `with lib.maintainers` even if only one maintainer.
