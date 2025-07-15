From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 21:20:26 +0000
Message-ID: <425068.rc2208711530@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205327324@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205327324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2208711530
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix

> Ah my mistake. Does that have `allowAliases` disabled, or will we just need to _remember_ to switch when we bump the pinned nixpkgs?

I believe we'd get the delayed warning at some point, doesn't look like it disables aliases right now.

> Good point. I guess this should follow a similar timeframe to the delayed warning?
> 
> What's the best way to track doing that; should we open an issue on the formatting project board about updating documentation after a certain date?

Yeah that kind of timeline. Seems reasonable.
