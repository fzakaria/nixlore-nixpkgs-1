From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: add nushell-integration test
Date: Thu, 13 Feb 2025 17:41:13 +0000
Message-ID: <381384.c2657317808@nixpkgs.nixlore.dev>
In-Reply-To: <381384@nixpkgs.nixlore.dev>
References: <381384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381384#issuecomment-2657317808
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'd also be blocked on zoxide releasing a fix and that fix being released on nixpkgs

That's a fair point. In my experience, the zoxide devs are quite quick to deliver fixes (the last one was fixed a day after it was reported). And zoxide is quite popular.
I don't know what your preferences are here, but in my experience from the Neovim ecosystem, nobody complains about an update PR being open for a week until plugins and downstream packages are fixed. And it's nice to have a bit of stability.
If a test fails and a fix doesn't land soon enough, it could always be disabled.

> I feel like this kind of test should be added by users to their own config if they want to.

That's the problem. I don't want my nixpkgs bumps to be blocked on a broken nushell integration :sweat_smile:.
So the alternative for me would be to create my own flake, with nushell and all the packages that have a nushell integration as outputs, and to add the tests there. Wouldn't be the end of the world I guess.
