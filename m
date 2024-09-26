From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-16
Date: Thu, 26 Sep 2024 08:59:56 +0000
Message-ID: <341168.rc1776669851@nixpkgs.nixlore.dev>
In-Reply-To: <341168.patch.21ba7effdca5@nixpkgs.nixlore.dev>
References: <341168@nixpkgs.nixlore.dev> <341168.patch.21ba7effdca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341168#discussion_r1776669851
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pixman,
> +  fcft,
> +  wayland,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dwlb";
> +  version = "unstable-2024-09-11";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

must start with a digit
