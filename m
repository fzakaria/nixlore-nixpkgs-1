From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: signal-desktop
Date: Sun, 22 Jun 2025 17:19:42 +0000
Message-ID: <418971.c2994332558@nixpkgs.nixlore.dev>
In-Reply-To: <418971@nixpkgs.nixlore.dev>
References: <418971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418971#issuecomment-2994332558
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin I would be hesitant to backport #403859 as is right now.

How about we could introduce that version as ~~`gn_2168`~~ (edit: `gn_2233`) as a stop-gap solution (see https://github.com/NixOS/nixpkgs/pull/403859#issuecomment-2949428544)?
That would also allow this to not go through `staging` for this.
