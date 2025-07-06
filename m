From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonring: init at 0.0.950
Date: Sun, 06 Jul 2025 06:38:26 +0000
Message-ID: <422840.rc2188051509@nixpkgs.nixlore.dev>
In-Reply-To: <422840.patch.b30e1041cd20@nixpkgs.nixlore.dev>
References: <422840@nixpkgs.nixlore.dev> <422840.patch.b30e1041cd20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422840#discussion_r2188051509
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonring/package.nix b/pkgs/by-name/mo/moonring/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  makeDesktopItem,
> +  makeWrapper,
> +  p7zip,
> +  requireFile,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
There's a job getting done to make it propagate differently than `rec`
