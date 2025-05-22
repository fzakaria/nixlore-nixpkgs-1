From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Thu, 22 May 2025 22:22:34 +0000
Message-ID: <395991.c2902737072@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#issuecomment-2902737072
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is not appreciably less pure than it was before. Nothing extra is sourced outside of the sysinit.vim and the exrc files, and it only sources exrc when you turn exrc on

Hm. That's not as bad as I was imagining.

To be really pedantic, sourcing `sysinit.vim` when it wasn't before could be seen as a backwards incompatibility. But I'm not sure we need to be _that_ pedantic.

I still feel there's value in a release note, but maybe it doesn't need to go in the "backwards incompatibilities" section?

I'd be keen to hear where others think the best place for the release note is, and how in-depth it ought to be.
