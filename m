From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "treewide: remove usage of deprecated apple_sdk framework stubs"
Date: Mon, 21 Apr 2025 23:31:37 +0000
Message-ID: <400565.c2819701252@nixpkgs.nixlore.dev>
In-Reply-To: <400565@nixpkgs.nixlore.dev>
References: <400565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400565#issuecomment-2819701252
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, GitHub doesn't try to automatically merge conflicts unfortunately even if some strategy of git could merge it. I've manually merged the PR to staging for this reason before.



> The Darwin rework was announced [at the very top of the NixOS 24.11 release notes](https://nixos.org/manual/nixos/stable/release-notes#sec-release-24.11)

Ah, so this is related to that one, I did not make the connection earlier then (I guess I'm a bit tired, 6 months should have given it away…).
