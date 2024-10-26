From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slint-lsp: 1.5.1 -> 1.8.0
Date: Sat, 26 Oct 2024 07:10:28 +0000
Message-ID: <351029.rc1817704674@nixpkgs.nixlore.dev>
In-Reply-To: <351029.patch.0fd68a31294d@nixpkgs.nixlore.dev>
References: <351029@nixpkgs.nixlore.dev> <351029.patch.0fd68a31294d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351029#discussion_r1817704674
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/slint-lsp/default.nix b/pkgs/development/tools/misc/slint-lsp/default.nix

I'd recommend moving this file to `by-name` so you can use the merge bot in the future.
