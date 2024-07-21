From: "andyhhp" <andyhhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 12:22:37 +0000
Message-ID: <324693.rc1685726961@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685726961
X-GitHub-Login: andyhhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.18/4.18.nix b/pkgs/applications/virtualization/xen/4.18/4.18.nix
> @@ -0,0 +1,194 @@
> [...]
> +      "firmware/etherboot/ipxe.git" = {
> +        src = fetchFromGitHub {
> +          owner = "ipxe";
> +          repo = "ipxe";
> +          rev = "b66e27d9b29a172a097c737ab4d378d60fe01b05";
> +          hash = "sha256-TKZ4WjNV2oZIYNefch7E7m1JpeoC/d7O1kofoNv8G40=";
> +        };
> +        meta.description = "Xen's fork of iPXE";

It's not a fork, as highlighted best that you're referencing upstream ipxe on github.

Xen has local mirrors of ipxe/seabios/ovmf and the internals of the Xen build refer to a known good configuration, but they are just mirrors.
