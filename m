From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: link $lib/lib -> $lib/$targetConfig correctly and consistently
Date: Sat, 16 Mar 2024 17:49:04 +0000
Message-ID: <296219.c2002061755@nixpkgs.nixlore.dev>
In-Reply-To: <296219@nixpkgs.nixlore.dev>
References: <296219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296219#issuecomment-2002061755
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge any idea if there's an easy way to see the actions that were triggered by a PR (meaning, can I see if the action is still running or if it has failed for this PR)?

Failing that when I get home I can try doing a `nixpkgs-review` on my laptop for `aarch64-darwin` and `x86_64-darwin`, though that looks like it'll be about 8000 packages :l
