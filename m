From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Sun, 30 Mar 2025 22:16:50 +0000
Message-ID: <362414.c2764771311@nixpkgs.nixlore.dev>
In-Reply-To: <362414@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#issuecomment-2764771311
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... not sure if my suggestion to upgrade `rules_cc` to something newer than 0.1.1 is feasible if it is so far off.

I am convinced now this is not something we should work around in bazel 8. Bazel 8 actually just introduces a minimal `rules_cc` and that is fine. Other projects might require a newer `rules_cc` because they depend on other things that pull in a rules_cc that has not the fix yet. So I think nothing to block this PR, it is up to the projects compiling things with bazel 8+ to fix that.

So LGTM to me.
