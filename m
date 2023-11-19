From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: beets
Date: Sun, 19 Nov 2023 21:30:13 +0000
Message-ID: <268516.c1817983284@nixpkgs.nixlore.dev>
In-Reply-To: <268516@nixpkgs.nixlore.dev>
References: <268516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268516#issuecomment-1817983284
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed on beets master in beetbox/beets@2106f47 (not available in any tagged releases yet). I've applied this as a patch and it fixes the issue, although I'm now seeing build issues with `test_aura.py` which I'm looking into.
