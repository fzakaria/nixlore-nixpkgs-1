From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp: 1.6.0 -> 1.9.0
Date: Wed, 21 May 2025 09:09:10 +0000
Message-ID: <409172.c2897197235@nixpkgs.nixlore.dev>
In-Reply-To: <409172@nixpkgs.nixlore.dev>
References: <409172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409172#issuecomment-2897197235
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm in support of trying to get this upgraded. Thanks for opening the PR!
>
> The direct package itself seems to be good to me. But it seems like we're in a shared dependency conflict. This `oterm` package depends on `mcp<1.7,>=1.6.0`. I'm not sure the exact nixpkgs policy but maybe we need to upgrade that one first?

Damn, you're right. I just got in touch with the author of oterm to check.
