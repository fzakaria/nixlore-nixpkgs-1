From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: build on darwin
Date: Wed, 15 May 2024 16:16:36 +0000
Message-ID: <311919.c2112961645@nixpkgs.nixlore.dev>
In-Reply-To: <311919@nixpkgs.nixlore.dev>
References: <311919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311919#issuecomment-2112961645
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I'd mostly given up trying to maintain Darwin stuff because even when I could get it working locally on my Apple hardware, it seems like Darwin builds are not fully hermetic and thus they may not work on Hydra even if they work locally, due to SDK versions or something along those lines.

I can try to make sure the Darwin build works on my Mac mini but I can not guarantee it will remain unbroken everywhere. I'm not sure if I can commit to maintaining packages with Darwin support.

Somewhat less related, [I already had a Ruffle update in flight](https://github.com/NixOS/nixpkgs/pull/308399). Unfortunately, though, merging of PRs, even after review, feels like it has slowed down very significantly, so it has been sitting around and likely will continue to sit around for at least a few more weeks. I suppose depending on what order the PRs get merged in, one of us will have to rebase.
