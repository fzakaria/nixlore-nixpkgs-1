From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mozillavpn:_2.24.3_=E2=86=92_2.25.0?=
Date: Thu, 30 Jan 2025 22:22:48 +0000
Message-ID: <378130.rc1936371874@nixpkgs.nixlore.dev>
In-Reply-To: <378130.rc1936358757@nixpkgs.nixlore.dev>
References: <378130@nixpkgs.nixlore.dev> <378130.rc1936358757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378130#discussion_r1936371874
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
> @@ -23,27 +22,15 @@
> [...]
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "mozillavpn";
> -  version = "2.24.3";
> +  version = "2.25.0";
>    src = fetchFromGitHub {
>      owner = "mozilla-mobile";
>      repo = "mozilla-vpn-client";
>      rev = "v${finalAttrs.version}";

Switched.
