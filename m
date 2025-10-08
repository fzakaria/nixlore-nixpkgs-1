From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zotero{,-beta}: refactor & update
Date: Wed, 08 Oct 2025 10:24:05 +0000
Message-ID: <409474.rc2413383049@nixpkgs.nixlore.dev>
In-Reply-To: <409474.patch.b51f443dbfd8@nixpkgs.nixlore.dev>
References: <409474@nixpkgs.nixlore.dev> <409474.patch.b51f443dbfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409474#discussion_r2413383049
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero-beta/linux.nix b/pkgs/by-name/zo/zotero-beta/linux.nix
> @@ -0,0 +1,156 @@
> [...]
> +  libjack2,
> +  pulseSupport ? true,
> +  libpulseaudio,
> +  sndioSupport ? true,
> +  sndio,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
