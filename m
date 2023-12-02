From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] teleport_11: 11.3.25 -> 11.3.27
Date: Sat, 02 Dec 2023 09:59:11 +0000
Message-ID: <269730.c1837108011@nixpkgs.nixlore.dev>
In-Reply-To: <269730@nixpkgs.nixlore.dev>
References: <269730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269730#issuecomment-1837108011
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can't move forward without @bjornfor removing their objection

Isn't this PR a backport of 80dc2acd23b198e61bd39f12d65fbd694e69dbb1 from master, but without the reference to that commit (i.e. done without `git cherry-pick -x`)? If this PR is supposed to be merged, why not fix that? And if teleport_11 should be removed, then remove it in master and then backport that too?

What am I missing?
