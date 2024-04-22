From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Mon, 22 Apr 2024 20:40:02 +0000
Message-ID: <291339.c2070914417@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2070914417
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will only be true if there's a comment on the PR saying that it will close this PR.

This is wrong. GitHub recongises proper merges into the main branch of a repo if the commits match, and since staging-next got this PR in via a merge commit that preserved this entire history, GitHub will either close-close this PR as all included commits landed via another PR, or close-merge it as all included commits are in the main branch - this is ambiguous to me and I don't think made clear in any documentation.
