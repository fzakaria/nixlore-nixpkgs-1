From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] nuget-to-json: fix silent error after curl update
Date: Tue, 18 Mar 2025 13:36:08 +0000
Message-ID: <390936.c2733265445@nixpkgs.nixlore.dev>
In-Reply-To: <390936@nixpkgs.nixlore.dev>
References: <390936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390936#issuecomment-2733265445
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it isn't smart enough to pick the last commit hash in case a commit is cherry-picked multiple times. I chose to approve it anyways because I don't think that warrants blocking this PR, it's just a sanity check anyways.
