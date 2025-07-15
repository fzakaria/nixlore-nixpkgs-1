From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 17:09:11 +0000
Message-ID: <425068.rc2208078252@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205327324@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205327324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2208078252
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix


> - `check-nix-code-blocks` is used in CI to ensure the codebase is formatted with the right version, so it's still using the older pinned CI Nixpkgs. If this is changed, the check fails

Ah my mistake. Does that have `allowAliases` disabled, or will we just need to _remember_ to switch when we bump the pinned nixpkgs?

> - The others are documentation, which should stay at `nixfmt-rfc-style` for now, because not everybody has a `nixfmt` that points to the rfc style version, older versions still point to the classic one.

Good point. I guess this should follow a similar timeframe to the delayed warning?

What's the best way to track doing that; should we open an issue on the formatting project board about updating documentation after a certain date?
