From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-cli-extensions: update at 2024-07-29
Date: Mon, 29 Jul 2024 13:54:39 +0000
Message-ID: <330864.c2256014568@nixpkgs.nixlore.dev>
In-Reply-To: <330864@nixpkgs.nixlore.dev>
References: <330864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330864#issuecomment-2256014568
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My goal here was to learn the process. Because last time I got it wrong. And now, it seems I also got it wrong again. And then, I was thinking on how this should be automated.

Okay, got it. :)

So when I update these extensions, I will call `git add -p` and commit the hunks that init or remove things, or that are close together manually. You can basically skip every hunk that updates exactly one extension. The script can then do the rest. I thought a bit about automatizing it further, but I think it would require so much work and not save much time (for me).

> Can you clarify the problem?

Sure, sorry. The last commit is actually a new extension, so the commit message should be `...: init at 1.0.0.b1`
