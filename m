From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 13:23:00 +0000
Message-ID: <419481.c3000479083@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-3000479083
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Those will appear in the "updated" category _again_ on the next run.

I hadn't considered that. So for the first several runs the "recently updated" results will mostly consist of PRs updated by the prior run, instead of PRs updated by contributors.

This shouldn't be a _problem_, per se... We don't limit _how many_ "recent" PRs we will process, so it shouldn't leave any PRs un-labelled. It just means the number of pages each run has to iterate through will be higher than usual.
