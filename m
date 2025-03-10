From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isd: 0.2.0 -> 0.5.1
Date: Mon, 10 Mar 2025 13:04:12 +0000
Message-ID: <388396.c2710532539@nixpkgs.nixlore.dev>
In-Reply-To: <388396@nixpkgs.nixlore.dev>
References: <388396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388396#issuecomment-2710532539
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe your config is too old and they don't have an automatic migration script. Can you try deleting `~/.config/isd`? If this is the case, I assume we should mention this in the release notes.

Interesting, I ran the old `isd` right before testing this PR just to see what it was supposed to function like. It does create a `~/.config/isd/schemas.json` automatically and that caused the error.... 

I do love the function of this app, so thanks for updating it for me to discover :)
