From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Tue, 25 Jun 2024 11:34:43 +0000
Message-ID: <288931.c2188697484@nixpkgs.nixlore.dev>
In-Reply-To: <288931@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#issuecomment-2188697484
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heywoodlh, don't get discouraged if you are having a rough start here at nixpkgs.

What happens is, you don't know the format of things yet. So you get these endless partial review loops and delays.
Once you get the hang of things, you start getting instant merges (which often happens to me and others).
Also, once you start helping you get back and forth reviews from contributors that are alike (same ecosystem).
So things flow faster.
Because you end up forwarding PRs to the right people. Like, this being a Darwin PR, a darwin maintainer is more likely to review it for you. (I'm not a darwin maintainer, for example.)
I multi-task over many unrelated tasks, so the feedback you are going to get might vary.
Whenever someone thinks your code is good, they're very likely to merge it.
We don't like open PRs/issue. We strive to close them all.
It is just too much for not that many contributors. And there are [competing tasks](https://github.com/NixOS/nixpkgs/pull/275180#issuecomment-2018635519).
Anyway, my point is, I expect your nixpkgs experience to improve over time.
Just keep going. And don't mind the delays.

I recommend having a personal nixpkgs fork (for cherry-picking commits) and a nix overlay (for doing experiments and being a limbo for nixpkgs).
