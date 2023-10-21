From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updated bruno to v0.26.0
Date: Sat, 21 Oct 2023 10:02:53 +0000
Message-ID: <262453.c1773740298@nixpkgs.nixlore.dev>
In-Reply-To: <262453@nixpkgs.nixlore.dev>
References: <262453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262453#issuecomment-1773740298
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on packaging it from source but I am blocked on a upstream issue  [1]. I think this can be merged first before that gets solved then I rebase my PR to latest master when the first release after merging that PR happens.

BTW rename the commit (git commit --amend) and the PR to `bruno: 0.17.0 -> 0.26.0` as said in CONTRIBUTING.md.

Then I will test and if OK then LGTM.

[1] https://github.com/usebruno/bruno/pull/708
