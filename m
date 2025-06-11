From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp: fix QR code scanning
Date: Wed, 11 Jun 2025 02:52:51 +0000
Message-ID: <415533.rc2139096072@nixpkgs.nixlore.dev>
In-Reply-To: <415533.patch.594528479711@nixpkgs.nixlore.dev>
References: <415533@nixpkgs.nixlore.dev> <415533.patch.594528479711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415533#discussion_r2139096072
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
> @@ -62,13 +63,22 @@ stdenv.mkDerivation rec {
>        gtk4
>        libadwaita
>        zbar
> +      libcamera

```suggestion
      libcamera
      pipewire
```
