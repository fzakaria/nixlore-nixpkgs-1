From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnupatch: 2.7.6 -> 2.7.6-unstable-2024-08-25
Date: Thu, 05 Sep 2024 04:46:54 +0000
Message-ID: <337961.rc1744795588@nixpkgs.nixlore.dev>
In-Reply-To: <337961.rc1744248411@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev> <337961.rc1744248411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961#discussion_r1744795588
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix

I’m not really sure if gnulib even uses/needs python3, i.e. by default gnulib-tool does a PATH lookup before using Python implementation (unless `GNULIB_TOOL_IMPL` is explicitly set).

https://github.com/coreutils/gnulib/blob/6e95321249ae6986c3df764a6e539f8b5be13948/gnulib-tool#L161
