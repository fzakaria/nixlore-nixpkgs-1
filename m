From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holos: init at 0.104.1
Date: Sun, 09 Mar 2025 11:27:37 +0000
Message-ID: <384434.c2708809545@nixpkgs.nixlore.dev>
In-Reply-To: <384434@nixpkgs.nixlore.dev>
References: <384434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384434#issuecomment-2708809545
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the teams I have pinged are unrelated to the PR; though I am sure the point you are trying to make is that a kubernetes tool provided as a go package is not actually relevant to NixOS/golang or NixOS/kubernetes. Apologies if you got two notices or certainly if you received more via the initial review request and thank you for directing us to the relevant matrix chat channel I was not previously aware of.

My confusion is that, following either the first or second approval above, which would be 8 days or 5 days ago: 

**What would be the barrier to having all PRs in the state of this one or with even more approvals to enter an automated merge queue**? 

Any downstream failure would be more a question of problems with the CI system than passing all of the existing CI and more than 3 + N sets of human eyes up to whatever N is brave enough to take the risk of merging.

- https://discourse.nixos.org/t/merge-fast-and-break-things/16957
- https://discourse.nixos.org/t/prs-reaching-the-right-reviewers/51312

Part of the confusion is probably that there are also many potentially relevant threads on discourse at least four of which should be a single one

- https://discourse.nixos.org/t/prs-ready-for-review/1016
- https://discourse.nixos.org/t/prs-ready-for-review/3032
- https://discourse.nixos.org/t/prs-ready-for-review-january/2002
- https://discourse.nixos.org/t/prs-ready-for-review-december/1711
- https://discourse.nixos.org/t/discussion-pr-reviews/2619
- https://discourse.nixos.org/t/prs-already-reviewed/2617

We have followed the recommendations above and will make use of them in the future.
Again, we acknowledge that essentially everyone here is volunteering, we deeply appreciate the efforts of the nix community, and would always prefer to accomplish these tasks with minimal effort on the part of the nix commiters team.

- [#review-requests:nixos.org](https://matrix.to/#/!zihVdbsMjkhRfMQMXv:nixos.org/$M1GDuly3TwbblyTB1AaFB7KKx6z9oxd832Cj7J-AL-U)
- [discourse 1](https://discourse.nixos.org/t/prs-ready-for-review/1016/195), [discourse 2](https://discourse.nixos.org/t/prs-ready-for-review/3032/5268), ...
⬇️
