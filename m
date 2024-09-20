From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manifold: 2.5.1-unstable-2024-09-06 -> 2.5.1-unstable-2024-09-15
Date: Fri, 20 Sep 2024 16:30:36 +0000
Message-ID: <342211.c2364100174@nixpkgs.nixlore.dev>
In-Reply-To: <342211@nixpkgs.nixlore.dev>
References: <342211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342211#issuecomment-2364100174
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These long queue times on the CI for darwin even if darwin is disabled in the first place is pretty annoying. It adds a couple of days of queuing time just to discover that it can be skipped, all the while the CI looks like 'still running'.

 I am now almost tempted to update to head again, but I guess that will delay things even more as submitters probably only look at PRs once the checkmark is there ...
