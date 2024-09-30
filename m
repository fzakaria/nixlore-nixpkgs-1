From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: fix compilation with rust 1.80
Date: Mon, 30 Sep 2024 11:43:20 +0000
Message-ID: <345219.rc1780963147@nixpkgs.nixlore.dev>
In-Reply-To: <345219.rc1780004166@nixpkgs.nixlore.dev>
References: <345219@nixpkgs.nixlore.dev> <345219.rc1780004166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345219#discussion_r1780963147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/quickwit/update-time-for-rust-1.80.patch b/pkgs/servers/search/quickwit/update-time-for-rust-1.80.patch

🤔 I think I had a similar problem when fixing wezterm. I think it got suggested to me to copy the already vendored Cargo.lock in postPatch to the normal location.
