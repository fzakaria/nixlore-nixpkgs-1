From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu, slstatus, st, dwm, slock: add updateScript
Date: Fri, 22 Mar 2024 03:55:31 +0000
Message-ID: <297748.c2014308141@nixpkgs.nixlore.dev>
In-Reply-To: <297748@nixpkgs.nixlore.dev>
References: <297748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297748#issuecomment-2014308141
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A suggestion of workflow:
1. In your local copy, synchronize master 
2.  Create and checkout a branch called (say) `maintainers-add-qusic`
3. In `add-qusic-to-maintainers` create a commit adding qusic to maintainers
4. For each package P you want to adopt
   1. Create a new branch from `maintainers-add-qusic` called `P-adopt`
   2. Create a commit doing your changes

Then, create PRs for each of those commits.
However, you will mark all as draft except the `maintainers-add-qusic`, and you will explain that your intention is to became the new maintainer of the `P-adopt` packages.

What do you think?

The idea is that you can rebase them later more easily without the need for waiting for you being added to maintainers first.
