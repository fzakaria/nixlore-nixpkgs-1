From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rita: 4.8.0 -> 4.8.1
Date: Wed, 31 Jan 2024 00:48:23 +0000
Message-ID: <276207.c1918163301@nixpkgs.nixlore.dev>
In-Reply-To: <276207@nixpkgs.nixlore.dev>
References: <276207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276207#issuecomment-1918163301
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it mean that for each of these N PRs I need to run:

The first 4 lines (creating the branch for backport from the correct base commit) only has to be done once. The cherry-pick need to be run for every commit involved.

There's no need to strictly follow the examples either. It's just what the bot uses to create these backport PRs.

> In the example code, `5ca9a64f2ea7305e54451600e4bd6d595da9cae9` is the latest commit ID of each PR?

The list of all commits in the PR, only a single for this PR.

> Also 276207 should change as well or it is the PR label of the latest merged PR of the tool package?

Just some random branch name, feel free to come up with your own.
