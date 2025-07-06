From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: remove unused uthash dependency
Date: Sun, 06 Jul 2025 13:04:21 +0000
Message-ID: <422906.c3041453940@nixpkgs.nixlore.dev>
In-Reply-To: <422906@nixpkgs.nixlore.dev>
References: <422906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422906#issuecomment-3041453940
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect i know what happened.
- I pushed the rebase to staging (without setting the PR to draft)
- ofborg started running (on the rebased PR targetting master still)
- i basically instantly switched the PR target
- CI closed/reopened, restarting ofborg
- ofborg finished and tagged merge conflict
- second ofborg invocation removed merge conflict tag
