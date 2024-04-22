From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [staging-next] gst_all_1.*,python3Packages.gst-python: follow-up for 1.22.9 -> 1.24.2 bump
Date: Mon, 22 Apr 2024 21:35:34 +0000
Message-ID: <306016.rc1575383413@nixpkgs.nixlore.dev>
In-Reply-To: <306016.patch.6023993a2bbb@nixpkgs.nixlore.dev>
References: <306016@nixpkgs.nixlore.dev> <306016.patch.6023993a2bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306016#discussion_r1575383413
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -148,6 +147,7 @@ stdenv.mkDerivation rec {
>    ]) ++ lib.optionals stdenv.isDarwin [
>      Cocoa
>    ] ++ lib.optionals stdenv.isLinux [
> +    libdrm

Doh, I caught myself breaking this in base but not good.
