From: "otakutyrant" <otakutyrant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libass: enable libunibreak
Date: Sat, 12 Dec 2026 07:53:53 +0000
Message-ID: <600841.rc4897614010@nixpkgs.nixlore.dev>
In-Reply-To: <600841.rc4892629279@nixpkgs.nixlore.dev>
References: <600841@nixpkgs.nixlore.dev> <600841.rc4892629279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600841#discussion_r4897614010
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
> @@ -31,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    configureFlags = [
> +    "--enable-libunibreak" # Ensure proper Unicode/CJK line-breaking support

Done.
