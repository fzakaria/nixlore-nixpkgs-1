From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dqlite: build fail with "conflicting types for 'float_t'; have 'double'"
Date: Tue, 08 Jul 2025 17:16:02 +0000
Message-ID: <422385.c3049718807@nixpkgs.nixlore.dev>
In-Reply-To: <422385@nixpkgs.nixlore.dev>
References: <422385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422385#issuecomment-3049718807
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor @prince213 please backport https://github.com/NixOS/nixpkgs/commit/79bd3e9c48b26697c0b6ef4ec3b736e0de62b0be to stable...

@ the rest: you'll need to overlay an overrideAttrs call to add those patches in the linked commit until it's backported. https://nixos.wiki/wiki/Overlays

i would provide an example instead of a breadcrumb but i manage my nixpkgs differently than most people, eschewing flakes *and* channels instead manually setting NIX_PATH to a local nixpkgs git checkout with the commit cherry-picked in to the stable branch
