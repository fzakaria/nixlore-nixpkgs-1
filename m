From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: broaden `useCcForLibs` condition
Date: Mon, 16 Sep 2024 10:09:31 +0000
Message-ID: <341715.c2352501412@nixpkgs.nixlore.dev>
In-Reply-To: <341715@nixpkgs.nixlore.dev>
References: <341715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341715#issuecomment-2352501412
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense – so I guess you reckon this conditional should stay for the long‐term and maybe just the comment updated?

My hope is that we can get to a place where we’re packaging only the versions of GCC supported by upstream, which seems to be about ~4 at a time, if that changes the calculus any.
