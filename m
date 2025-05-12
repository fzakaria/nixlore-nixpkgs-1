From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: don't recommend using emulator for completions
Date: Mon, 12 May 2025 01:45:30 +0000
Message-ID: <406310.c2870483528@nixpkgs.nixlore.dev>
In-Reply-To: <406310@nixpkgs.nixlore.dev>
References: <406310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406310#issuecomment-2870483528
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, can you just `git revert 149a6e0a917d7704ba58614eda817f39e8245e7a` and add your description to that commit? Better than doing it by hand.

To clarify: `git revert` that commit, then keep the title and "this reverts..." text, but then add the reasoning. Thanks! :)
