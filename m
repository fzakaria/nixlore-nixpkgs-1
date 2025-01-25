From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua,uiua-unstable: useFetchCargoVendor
Date: Sat, 25 Jan 2025 05:52:52 +0000
Message-ID: <376519.r2573941889@nixpkgs.nixlore.dev>
In-Reply-To: <376519@nixpkgs.nixlore.dev>
References: <376519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376519#pullrequestreview-2573941889
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This seems correct for `uiua` and `uiua-unstable`. 

I worry about @Defelo's report of slow performance, I think it may be worth investigating. Seeing as you've made a bunch of PRs changing this for other packages as well, we'll probably quickly learn if this is a general problem from those other reviews.
