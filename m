From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: use explicit name imports in `lib/systems`
Date: Mon, 25 Mar 2024 20:33:37 +0000
Message-ID: <295374.c2018865369@nixpkgs.nixlore.dev>
In-Reply-To: <295374@nixpkgs.nixlore.dev>
References: <295374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295374#issuecomment-2018865369
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> others might disagree with me on this, but I think I prefer `lib.<name>` unless it is used so many times `let inherit (lib) name; in ...` really makes things briefer.

I wonder if I can construct a re-writer that would follow this preference...

My preference is the opposite (as you can see) but that's mostly because I like consistency of the thorough variety ([the notable hob-goblin of small minds](https://www.goodreads.com/quotes/353571-a-foolish-consistency-is-the-hobgoblin-of-little-minds-adored)).
