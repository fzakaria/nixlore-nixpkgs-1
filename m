From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix unicode support
Date: Tue, 18 Mar 2025 16:05:41 +0000
Message-ID: <390887.c2733827566@nixpkgs.nixlore.dev>
In-Reply-To: <390887@nixpkgs.nixlore.dev>
References: <390887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390887#issuecomment-2733827566
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi pinging you ... this package has no maintainer but you made the last change.

Updating from version 6.4 to 6.5 introduced this change. Maybe you could have look and review this PR?

The problem becomes visible when building `nix build github:NixOS/nixpkgs/d1983226a05fd11159de5ce947c45223f495ecb1#libtinfo` on the latest master. It depends on ncurses without unicode support.

Since this patch triggers many rebuilds, I made this PR against staging.
