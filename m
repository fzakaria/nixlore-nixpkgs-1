From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Tue, 25 Mar 2025 14:29:34 +0000
Message-ID: <389363.c2751459169@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2751459169
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, same (on Plasma6):
- Dolphin: no drag&drop, copy paste doesn't copy file
- Pcmanfm: drap&drop doesn't copy file, copy paste doesn't copy file
- Thunar: no drag&drop, copy paste works

With the flatpak tho, all of the above works, so this doesn't seem to be a logseq bug? Unless this is a problem with logseq master...

I couldn't build `0.10.9` with nix, but when building without nix and then running on `electron_27` everything also works. On logseq master on `electron` without this PR (ergo without nix) I get the same buggy behavior, so once again it's an upstream problem...
