From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: fix compilation with rust 1.80
Date: Sun, 29 Sep 2024 10:02:00 +0000
Message-ID: <345219.rc1780004166@nixpkgs.nixlore.dev>
In-Reply-To: <345219.patch.d1f806d5d892@nixpkgs.nixlore.dev>
References: <345219@nixpkgs.nixlore.dev> <345219.patch.d1f806d5d892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345219#discussion_r1780004166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/quickwit/update-time-for-rust-1.80.patch b/pkgs/servers/search/quickwit/update-time-for-rust-1.80.patch

I don't think we need the patch here, we can just update the lock file directly
