From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Wed, 16 Jul 2025 15:45:40 +0000
Message-ID: <425516.c3079218501@nixpkgs.nixlore.dev>
In-Reply-To: <425516@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#issuecomment-3079218501
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And this PR is a net-plus of 13 lines. Nobody reads through this right now, and even fewer people will read through it afterwards.

It really does not add anything, except a comment. The goal of this PR is to make the most important stuff visible at the top, so that it's less overwhelming to newer maintainers. 

I completely agree with this idea as the nixpkgs PR template can be scary if it's your first time, and a lot of these checkboxes (ie. 80% of them) are so highly specific that they only matter if you update a module, documentation etc. While sure, we can cut down the amount of checks in the PR, I think this is really solid, and makes the most important stuff easily accessible by maintainers.

The current PR template has no hierarchy, and everything is shoved in an overly complex bullet points list that barely anybody ever uses. Cutting down would be orthogonal to this PR, and I think this needs to be done ASAP so that we can stop scaring away newcomers.

> Many authors just don't even bother to scroll down. 

Hence why it makes sense to move the important checkboxes at the top..? I don't understand your point. This goes in your direction if anything.

> There are sooo many PRs where no boxes are checked, no text is written, nothing

Again, another reason why we **need** to put the important checkboxes at the top. Most of your concerns would actually be solved by @llakala's proposal.
