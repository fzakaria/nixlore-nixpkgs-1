From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Fri, 09 Aug 2024 15:52:59 +0000
Message-ID: <333262.c2278256076@nixpkgs.nixlore.dev>
In-Reply-To: <333262@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#issuecomment-2278256076
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the feedback @hsjobeki !  Sorry I wasn't initially aware of the docs refactor and new convention.
Hopefully I got the syntax right, aside from the comments I just opened.

I also took the liberty to fold `runCommandLocal` into the same subsection as `runCommand`, to avoid having yet-another completely-identical inputs list.

PS: To make iterative review easier, until we are done I won't rebase to squash all the fixup commits... which I'm not looking forwards to doing, TBH  :sweat_smile:
