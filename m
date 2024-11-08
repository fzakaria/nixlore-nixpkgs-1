From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surreal-engine: init at 2024-11-08
Date: Fri, 08 Nov 2024 23:36:14 +0000
Message-ID: <337069.c2465901999@nixpkgs.nixlore.dev>
In-Reply-To: <337069@nixpkgs.nixlore.dev>
References: <337069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337069#issuecomment-2465901999
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that on https://github.com/dpjudas/SurrealEngine/commit/087fa2af7fd0ce51702dd4024b4ae15a88222678 it now launches fine on X11. I assume the leftover issues in-game are not a packaging issue (can't change keybinds, graphical artifacts at the start of the intro, characters are displayed upside-down in the session-config-dialogue-thingy, ...). Nonetheless pretty cool so far :)

@hughobrien can you update the PR?
