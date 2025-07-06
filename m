From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Sun, 06 Jul 2025 20:16:45 +0000
Message-ID: <422793.c3042498635@nixpkgs.nixlore.dev>
In-Reply-To: <422793@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#issuecomment-3042498635
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Should we _require_ commit references in reverts to the exact commit they are reverting? GitHub UI revert **don't** do this, but `git revert` on the command line does it.

If I see a revert I really want to be able to find the PR or commit being reverted without doing a bunch of manual effort. I don’t care as much as Alyssa about whether it’s in the commit or PR message, but I think pointing to the thing you’re reverting in some form is a bare‐minimum requirement. If the web UI doesn’t do this then I guess GitHub has managed to find something so disappointing to do that it surprises even me…
