From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.21.6-0 -> 1.21.7-0
Date: Thu, 07 Mar 2024 00:16:44 +0000
Message-ID: <293882.r1921076479@nixpkgs.nixlore.dev>
In-Reply-To: <293882@nixpkgs.nixlore.dev>
References: <293882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293882#pullrequestreview-1921076479
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks.

Went through the diff though and noticed how we don't set `main.MakeVersion` (sure, I guess, we don't use `Make`. Will look into the code paths this is referencing though and check if we want to set it nonetheless.), `code.gitea.io/gitea/routers/api/forgejo/v1.ForgejoVersion` and `main.ForgejoVersion`.

But this isn't specific to this version bump.
Just something we forgot a long time and that went unnoticed until now.

Will look into sending a PR to fix this over the span of the next two weeks (unless someone beats me to it)^^

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
