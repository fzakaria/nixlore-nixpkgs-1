From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Sun, 28 Apr 2024 16:25:41 +0000
Message-ID: <298641.c2081540735@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2081540735
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `jq`: wouldn't it be better to add another `wrapProgram` to the `netdata` package rather than modify the service?

For the second one: I am now reading more and it might not be a problem at all. 
See https://github.com/netdata/netdata/issues/16244#issuecomment-1771546675 & https://github.com/netdata/netdata/discussions/16105#discussioncomment-7261968. But I don't have the `net` section in "Containers & VMs" so I think it is an issue.
Anyway, it seems this issue runs deeper, so it's better to explore it separately.
