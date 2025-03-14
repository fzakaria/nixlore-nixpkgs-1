From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Mar 2025 14:23:56 +0000
Message-ID: <380691.r2685663052@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#pullrequestreview-2685663052
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this PR would greatly benefit from a description outlining what the overall goal is. Along with design decisions made (and why), features of the old system vs the new system; what is fixed, what is dropped, the state of treesitter updates with/without this PR, etc. Ideally, also a mention of updating by name vs by URL, examples of how usage has changed from the old system...
