From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rl-23.11: New outline proposal
Date: Sun, 26 Nov 2023 21:20:40 +0000
Message-ID: <270257.c1826900231@nixpkgs.nixlore.dev>
In-Reply-To: <270257@nixpkgs.nixlore.dev>
References: <270257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270257#issuecomment-1826900231
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [current "Nixpkgs internals" section](https://github.com/NixOS/nixpkgs/blob/5631ea37394bb38556cbb2b4142cd28ba49ff2d9/nixos/doc/manual/release-notes/rl-2311.section.md#nixpkgs-internals-sec-release-2311-nixpkgs-internals), none of these are actually Nixpkgs internal, they all change the interface of Nixpkgs! So I don't think we need such a section.

> The table of contents (TOC) should go last to prevent breaking the normal reading flow. At least breaking changes should have headings referencing the software they involve, so it appears in the TOC for quick scanning.

This sounds odd, table of contents are always at the beginning. If you think it would take up too much space (I don't think it would?), then you can make it smaller by not including the last heading level.

Furthermore, I think a section on packages is missing. Nixpkgs' interface is really structured in three incremental level, all of which get a new stable release:
- `nixos`
- `pkgs`
- `lib`

This is mirrored in the Nixpkgs top-level directory structure.
So I'd try to have a structure in the release notes that also mirrors that.
