From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: fix CVE-2021-45340
Date: Thu, 09 Jan 2025 15:36:19 +0000
Message-ID: <372312.rc1909034269@nixpkgs.nixlore.dev>
In-Reply-To: <372312.rc1908832740@nixpkgs.nixlore.dev>
References: <372312@nixpkgs.nixlore.dev> <372312.rc1908832740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372312#discussion_r1909034269
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsixel/package.nix b/pkgs/by-name/li/libsixel/package.nix
> @@ -43,7 +48,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "SIXEL library for console graphics, and converter programs";
>      homepage = "https://github.com/libsixel/libsixel";
> -    maintainers = [ ];
> +    maintainers = [ hzeller ];

oops, done.
