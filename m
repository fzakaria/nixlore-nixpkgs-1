From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix cryptography patching for in-expr version
Date: Thu, 22 Feb 2024 02:02:38 +0000
Message-ID: <290136.r1894729795@nixpkgs.nixlore.dev>
In-Reply-To: <290136@nixpkgs.nixlore.dev>
References: <290136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290136#pullrequestreview-1894729795
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, and NixOS tests pass on ofborg, merging.

I think it should have a comment though, because otherwise it looks like a bug, so I added the comment.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
