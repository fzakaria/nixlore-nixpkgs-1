From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Fri, 04 Oct 2024 02:16:43 +0000
Message-ID: <345121.c2392658656@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2392658656
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think the simplest thing for gamemode would be to keep the current changes, but open up a new PR to fix the unexpected merge behaviour of `listsAsDuplicateKeys` for non-list options.

PR #346299 has been created, but I'll hold off on marking this as ready for review until it's settled whether the new ("correct") behavior is going to be opt-in or opt-out.
