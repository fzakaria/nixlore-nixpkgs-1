From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-usbip: init at unstable-2024-03-11
Date: Sat, 14 Sep 2024 17:47:57 +0000
Message-ID: <341670.rc1759782082@nixpkgs.nixlore.dev>
In-Reply-To: <341670.rc1759695433@nixpkgs.nixlore.dev>
References: <341670@nixpkgs.nixlore.dev> <341670.rc1759695433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341670#discussion_r1759782082
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canokey-usbip/package.nix b/pkgs/by-name/ca/canokey-usbip/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  lib,
> +  python3,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "canokey-usbip";
> +  version = "unstable-2024-03-11";

Changed to prefix version with `0-` and add `unstableGitUpdater` to passthru
