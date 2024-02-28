From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kana: init at 1.4
Date: Wed, 28 Feb 2024 18:04:29 +0000
Message-ID: <292120.rc1506373188@nixpkgs.nixlore.dev>
In-Reply-To: <292120.patch.37e3d6284971@nixpkgs.nixlore.dev>
References: <292120@nixpkgs.nixlore.dev> <292120.patch.37e3d6284971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292120#discussion_r1506373188
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kana/package.nix b/pkgs/by-name/ka/kana/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +, cargo
> +, wrapGAppsHook4
> +, desktop-file-utils
> +, libadwaita
> +, gst_all_1
> +}:
> +
> +stdenv.mkDerivation rec {

What about finalAttrs?

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
