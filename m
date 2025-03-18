From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] nuget-to-json: fix silent error after curl update
Date: Tue, 18 Mar 2025 13:34:25 +0000
Message-ID: <390936.r2694572620@nixpkgs.nixlore.dev>
In-Reply-To: <390936@nixpkgs.nixlore.dev>
References: <390936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390936#pullrequestreview-2694572620
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think [the CI](https://github.com/NixOS/nixpkgs/actions/runs/13922335554/job/38958285178?pr=390936) wants the commit messages to remove references to 2afe69aeebe6b6deb7de91f326b9149f608645ca and 7a36c0ef0b08e07afec4f5300956941db2945efa, as I guess these are the original commits that won't end up being merged anymore.

Probably fine either way, since github should keep those commits available for lookup even unmerged.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
