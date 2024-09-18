From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Wed, 18 Sep 2024 09:57:30 +0000
Message-ID: <333702.c2358025252@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-2358025252
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t recall any ways to do it. This would require LLVM at runtime, so even if there was a way, it would affect installation size massively. (It would also suffer from the same unification issue)

Not at runtime, no: the monomorphisation would happen when building the caller.  Anyhow, it's not terribly relevant to this issue, sorry for starting that thread of conversation.

PS: Marking that tangent as off-topic, for everyone else.
