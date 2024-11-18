From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Mon, 18 Nov 2024 13:17:46 +0000
Message-ID: <354969.c2483021438@nixpkgs.nixlore.dev>
In-Reply-To: <354969@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#issuecomment-2483021438
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor update from 0.4.1 to 0.4.2, bumping up the version  in this PR.

> yea, I'm not sure either. For context, I use an ollama-flake to do most of my testing so I just replaced the inputs & occurrences (regex'd) in the nix file instead of an overlay/override. The only thing I was trying to point out was I'm not sure how the dependencies would resolve if we left gcc12 as an input when trying to build on cuda 11. how did you test cuda 11?

I didn't test CUDA 11 actually :). GCC 12 was introduced initially (https://github.com/NixOS/nixpkgs/commit/30a7446a159f3869d4e75f559e42f5f6cb3c6865). As we haven't received reports about this issue so far, it seems to be an uncommon scenario. I'm inclined to create a separate ticket for tracking it in the future if necessary.
