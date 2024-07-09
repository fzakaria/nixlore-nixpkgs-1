From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20240610 -> 20240709
Date: Tue, 09 Jul 2024 12:00:18 +0000
Message-ID: <325816.rc1670396841@nixpkgs.nixlore.dev>
In-Reply-To: <325816.patch.630eb4460b90@nixpkgs.nixlore.dev>
References: <325816@nixpkgs.nixlore.dev> <325816.patch.630eb4460b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325816#discussion_r1670396841
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/linux-firmware/default.nix b/pkgs/os-specific/linux/firmware/linux-firmware/default.nix
> @@ -7,11 +7,11 @@
>  
>  stdenvNoCC.mkDerivation rec {

I am baffled as to why this does not use `finalAttrs` yet, though obviously this is not a blocker.
