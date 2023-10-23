From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move xorg packages to own files
Date: Mon, 23 Oct 2023 08:27:25 +0000
Message-ID: <262669.rc1368303903@nixpkgs.nixlore.dev>
In-Reply-To: <262669.rc1368190375@nixpkgs.nixlore.dev>
References: <262669@nixpkgs.nixlore.dev> <262669.rc1368190375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262669#discussion_r1368303903
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/call-xorg.nix b/pkgs/servers/x11/xorg/call-xorg.nix

> I think it helps discoverability a lot, and allows us to actually drop those packages one by one if necessary.

You can already drop a package by removing it from the `tarballs.list` file.
