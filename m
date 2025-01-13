From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnet: fix cross build
Date: Mon, 13 Jan 2025 20:18:51 +0000
Message-ID: <370316.rc1913759385@nixpkgs.nixlore.dev>
In-Reply-To: <370316.rc1913742437@nixpkgs.nixlore.dev>
References: <370316@nixpkgs.nixlore.dev> <370316.rc1913742437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370316#discussion_r1913759385
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdnet/package.nix b/pkgs/by-name/li/libdnet/package.nix
> @@ -28,7 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
>      pkg-config
>      check

I'll check if it can be removed
