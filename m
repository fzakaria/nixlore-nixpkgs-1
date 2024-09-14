From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove environment.noXlibs
Date: Sat, 14 Sep 2024 23:30:28 +0000
Message-ID: <341717.r2305253530@nixpkgs.nixlore.dev>
In-Reply-To: <341717@nixpkgs.nixlore.dev>
References: <341717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341717#pullrequestreview-2305253530
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd like to review this PR in its inverse. If this module didn't exist, and @SuperSandro2000 were to open a PR adding it, how would it be reviewed, and would it be accepted?

I think it would be rejected. It is clear that this is a personally curated set of changes that suit a particular set of needs, without being particularly comprehensive and without care for the effects it has on the rest of the package set. It would make no sense to add it as is.

Therefore it makes most sense to remove it.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
