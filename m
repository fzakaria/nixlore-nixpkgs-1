From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: init at 0.89.0
Date: Mon, 15 Jul 2024 14:56:12 +0000
Message-ID: <310810.rc1677969352@nixpkgs.nixlore.dev>
In-Reply-To: <310810.rc1677961616@nixpkgs.nixlore.dev>
References: <310810@nixpkgs.nixlore.dev> <310810.rc1677961616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310810#discussion_r1677969352
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwjs-ffmpeg-prebuilt/package.nix b/pkgs/by-name/nw/nwjs-ffmpeg-prebuilt/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  inherit version;
> +
> +  src =
> +    let
> +      hashes = {
> +        "x64" = "sha256-4NYEoxm3TIZK1I1jKtMgqV+bO1tQ+dGEMfGDB/Egiio=";
> +        "ia32" = "sha256-4NYEoxm3TIZK1I1jKtMgqV+bO1tQ+dGEMfGDB/Egiio=";
> +      };

https://github.com/NixOS/nixpkgs/pull/310810#discussion_r1597506940 oddly enough.
