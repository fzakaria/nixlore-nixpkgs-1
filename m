From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] opera: drop
Date: Sun, 01 Jun 2025 17:58:25 +0000
Message-ID: <411473.c2927622771@nixpkgs.nixlore.dev>
In-Reply-To: <411473@nixpkgs.nixlore.dev>
References: <411473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411473#issuecomment-2927622771
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be clear, I don't want to block this PR, if both of you agree, please go ahead. I'm probably more pointing out that the contributing guidelines might need an update to consider these cases?

We did remove a few browsers too after branch-off before release (only in unstable and 25.05 tho). This were officially all exemptions for the breaking changes restriction. With the [security expectations documentation](https://github.com/NixOS/nixpkgs/pull/405187) (that especially also applies for browsers) I think removing it in 25.05 is the right call to do.
We should document this, I agree. Documentation can be improved on that one, but it's quite hard to write a policy that allows for removals like this, but not for every package that just now has a vulnerability.
