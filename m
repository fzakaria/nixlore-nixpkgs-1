From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: fix build for macOS
Date: Mon, 09 Dec 2024 05:52:11 +0000
Message-ID: <363327.c2526994118@nixpkgs.nixlore.dev>
In-Reply-To: <363327@nixpkgs.nixlore.dev>
References: <363327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363327#issuecomment-2526994118
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo, so do you have Apple Silicon hardware? That's amazing! Thank you for testing!

> mv: cannot stat '/nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/bin/QOwnNotes.app': No such file or directory

Yes, we just saw that in https://github.com/pbek/QOwnNotes/issues/2912#issuecomment-2526373528.

Can the paths in https://github.com/NixOS/nixpkgs/blob/22c3f2cf41a0e70184334a958e6b124fb0ce3e01/pkgs/applications/office/qownnotes/default.nix#L67-L72 be adapted to work for aarch64-darwin?

But why did it ever work on x86_64-darwin? 🤔
