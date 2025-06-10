From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] wlroots_0_19: init at 0.19.0; sway-unwrapped: 1.10.1 -> 1.11
Date: Tue, 10 Jun 2025 03:21:35 +0000
Message-ID: <415241.c2957566785@nixpkgs.nixlore.dev>
In-Reply-To: <415241@nixpkgs.nixlore.dev>
References: <415241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415241#issuecomment-2957566785
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wineee Do you think we should backport [`74dcd2d` (#411604)](https://github.com/NixOS/nixpkgs/pull/411604/commits/74dcd2dfa496f536af2d8d587836789175800ac3) too?

You can do that, but not necessary. Tinywl is only used for testing; no one actually uses it in practice.
