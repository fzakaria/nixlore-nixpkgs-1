From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.3.3 -> 0.4.1
Date: Fri, 08 Dec 2023 14:47:03 +0000
Message-ID: <272899.rc1420582589@nixpkgs.nixlore.dev>
In-Reply-To: <272899.patch.c5dd7489e97f@nixpkgs.nixlore.dev>
References: <272899@nixpkgs.nixlore.dev> <272899.patch.c5dd7489e97f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272899#discussion_r1420582589
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mission-center/default.nix b/pkgs/applications/misc/mission-center/default.nix
> @@ -100,18 +102,28 @@ stdenv.mkDerivation rec {
>      pango
>      sqlite
>      udev
> +    vulkan-loader

This is not needed.
