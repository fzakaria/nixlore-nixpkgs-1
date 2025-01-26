From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutter: fix cross compilation
Date: Sun, 26 Jan 2025 21:12:05 +0000
Message-ID: <376815.rc1929873567@nixpkgs.nixlore.dev>
In-Reply-To: <376815.rc1929794998@nixpkgs.nixlore.dev>
References: <376815@nixpkgs.nixlore.dev> <376815.rc1929794998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376815#discussion_r1929873567
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
> @@ -175,10 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail "libadwaita-1.so.0" "${libadwaita}/lib/libadwaita-1.so.0"
>    '';
>  
> -  postInstall = ''
> -    ${glib.dev}/bin/glib-compile-schemas "$out/share/glib-2.0/schemas"

✅ done
