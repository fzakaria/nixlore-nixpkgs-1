From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [WIP] noto-fonts: build from source
Date: Sun, 04 Aug 2024 18:49:12 +0000
Message-ID: <331341.rc1703346731@nixpkgs.nixlore.dev>
In-Reply-To: <331341.rc1699120351@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev> <331341.rc1699120351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341#discussion_r1703346731
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix

We can always append to the include dir to cflags like we do with harfbuzz for skia, so I'm not really set to what i did in that commit.
