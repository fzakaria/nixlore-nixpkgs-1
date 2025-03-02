From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Sun, 02 Mar 2025 22:13:29 +0000
Message-ID: <367229.c2692934508@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2692934508
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I found a fix that does not requires removing the tests. I will rise a PR to fish but can you guys test it too?

This does fix the kitty build for me.

Note that the release tag also has an incorrect version. https://github.com/fish-shell/fish-shell/issues/11176
