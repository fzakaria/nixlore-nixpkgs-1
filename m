From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6.qtmultimedia: Enable ffmpeg/VAAPI backend
Date: Mon, 04 Dec 2023 00:12:15 +0000
Message-ID: <271922.c1837652788@nixpkgs.nixlore.dev>
In-Reply-To: <271922@nixpkgs.nixlore.dev>
References: <271922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271922#issuecomment-1837652788
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One failure from nixpkgs-review (so far), on olive-editor-unstable

> /nix/store/4lxc6c85wgyc68rz8fl2b4mjg9h23pgn-openimageio-2.5.5.0-dev/include/OpenImageIO/Imath.h:26:13: fatal error: OpenEXR/ImathColor.h: No such file or directory
>    26 | #   include <OpenEXR/ImathColor.h>

This seems unrelated and already known (https://github.com/NixOS/nixpkgs/pull/260603#issuecomment-1826959307 saw it on master last week), and has its own PR #271909 going already.
