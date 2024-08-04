From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [WIP] noto-fonts: build from source
Date: Sun, 04 Aug 2024 15:52:57 +0000
Message-ID: <331341.rc1703271854@nixpkgs.nixlore.dev>
In-Reply-To: <331341.rc1699120351@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev> <331341.rc1699120351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341#discussion_r1703271854
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix

From what I know only the `/include` dir get added to the include flags and not `/include/$pname`, but what is common is that some library's put their headers under `/include/$name_chosen_by_lib`, but in this case, the include statement would need to look something like `#INCLUDE </$name_chosen_by_lib/a_header.h>`
