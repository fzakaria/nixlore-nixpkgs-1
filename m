From: "este-rs" <este-rs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_renoise:_3.3.2_=E2=86=92_3.4.3?=
Date: Sat, 16 Dec 2023 16:54:40 +0000
Message-ID: <271772.rc1428860321@nixpkgs.nixlore.dev>
In-Reply-To: <271772.rc1427202204@nixpkgs.nixlore.dev>
References: <271772@nixpkgs.nixlore.dev> <271772.rc1427202204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271772#discussion_r1428860321
X-GitHub-Login: este-rs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -79,7 +108,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.renoise.com/";
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>      license = lib.licenses.unfree;
> -    maintainers = [];
> -    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [ uakci ];
> +    platforms = lib.attrNames platforms;

Fixed in https://github.com/NixOS/nixpkgs/pull/271772/commits/c1f435acb5b9a50b1c1192eadede43bae7f55738.
