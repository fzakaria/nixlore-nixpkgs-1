From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridcoin-research: 5.4.6.0-hotfix-1 -> 5.4.7.0
Date: Sat, 16 Mar 2024 16:16:36 +0000
Message-ID: <296334.r1941117575@nixpkgs.nixlore.dev>
In-Reply-To: <296334@nixpkgs.nixlore.dev>
References: <296334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296334#pullrequestreview-1941117575
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For any users reading this. An upgrade to 5.4.7.0 is highly encouraged but not mandatory.

5.4.7.0's sole purpose is to disconnect version 5.4.5.0 and below nodes as the last cleanup action due to the inadvertent fork. (I recommend reading the the [release notes](https://github.com/gridcoin-community/Gridcoin-Research/releases/tag/5.4.7.0) for further info).

A backport could be beneficial, but since 5.4.6.0 is functional (albeit there may potentially be elevated CPU usage and network bandwidth due to orphan block traffic), I don't believe this is warranted

Reviewed-by: GiggleSquid <GiggleSquid@users.noreply.github.com>
