From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceptre: move to by-name; add license field; cleanup; update to 0-unstable-2024-8-26
Date: Sun, 07 Jul 2024 18:01:56 +0000
Message-ID: <325113.c2212524689@nixpkgs.nixlore.dev>
In-Reply-To: <325113@nixpkgs.nixlore.dev>
References: <325113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325113#issuecomment-2212524689
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it possible that rev bumping of this can be automated via a `passthru.updateScript { }`? Would be great so that it doesn't require manual bumping, especially if its a simple drv
> 
> You mean to undo updating, let the update bot handle it?

No no, this PR is great and should get merged. My comment meant moreso that in this PR, as part of the cleanup, maybe we can add an updateScript, assuming its possible
