From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: allow fetching unaccepted changes if the URL is stable
Date: Sat, 26 Apr 2025 11:43:50 +0000
Message-ID: <401863.c2832054892@nixpkgs.nixlore.dev>
In-Reply-To: <401863@nixpkgs.nixlore.dev>
References: <401863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401863#issuecomment-2832054892
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this looks good. I appreciate the mention that GitHub and other forges shouldn’t be relied upon to act this way.

I do think that “unmerged patches should be vendored” is generally the right heuristic, because the kinds of settings where you do have stable archiving of patches (mailing lists, mostly?) are also the kind where it’s often hard to get a usable direct URL to the patches. The kernel is certainly an exception, though.
