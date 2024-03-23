From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Compile in support for all current ROCm cards
Date: Sat, 23 Mar 2024 19:08:20 +0000
Message-ID: <277981.c2016578234@nixpkgs.nixlore.dev>
In-Reply-To: <277981@nixpkgs.nixlore.dev>
References: <277981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277981#issuecomment-2016578234
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change you are proposing here got merged through another PR, which made the `llama-cpp` build look more like the Flake in the upstream repo.

I'm sorry your proposed change did not get more attention.
It can be difficult for individual contributions to get noticed by the right people, because of the volume of PRs for this repo.

In case you want to contribute again in the future I have a few tips that help get your PR seen by the right people:
* Please follow the established conventions, they lead to a tidy contribution that's easier to find and manage
  - Following the PR naming convention of putting the changed package in front makes it easier for people to find your PR
    (e.g. llama-cpp: compile in support for all current ROCm cards).
  - Similarly, following the conventions for commit messages saves time and back and forth with reviewers.
 * When your PR is ready for review add the package maintainers to the reviewers in the Review panel on the right and side and request a review from them. If you don't get any attention from them try adding some recent/frequent contributors to the package in question.
 * You can also try posting your PR in the [Ready for review thread on Discourse](https://discourse.nixos.org/t/prs-ready-for-review/3032/2856)
