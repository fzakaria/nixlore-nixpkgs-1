From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Thu, 30 Nov 2023 20:32:05 +0000
Message-ID: <269551.c1834517456@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1834517456
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had some time to think about the message length issue, and I've decided to mark this ready for review as-is. This is for several reasons:
- The existence of appropriate web resources to link to generally seems outside the scope of this PR, and does not need to block this PR, either, as I see it. The message can be easily changed as the documentation landscape changes. As long as we aren't locking ourselves into anything, there's no reason to make "perfect" the enemy of "good".
  - As @NobbZ mentioned, any links we do put in the message need to keep working in the fairly long term, so adding a manual section and linking to it *is* locking ourselves into something if that's not where the information should really live.
- I actually do think that having the 4 main potential solutions listed in the error message itself is worth the cost in length, and the cost in potential spam when the executable isn't being called directly and might be repeated to the terminal many times before the user gets control back. Regardless of what the ideal is here, though, there just isn't a resource to link to in their place right now, so it's a moot point.
- Even in my view, the sub-points under "Write a nix expression ..." should ideally live on the web somewhere and just be linked from this message. However no such resource exists currently, and I feel the best place for it is nix.dev, not the nixpkgs manual. So, for now, I still think the best solution is to cover it as briefly as possible in the message itself.
