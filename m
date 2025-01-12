From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [BACKPORT]bilibili: 1.15.2-2 -> 1.16.1-3
Date: Sun, 12 Jan 2025 11:20:57 +0000
Message-ID: <372922.c2585692887@nixpkgs.nixlore.dev>
In-Reply-To: <372922@nixpkgs.nixlore.dev>
References: <372922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372922#issuecomment-2585692887
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Because you used `-x`, the check cherry picks job is now confirming for us, that the changes in here match the changes in the PRs:

https://github.com/NixOS/nixpkgs/actions/runs/12733005376/job/35488853134?pr=372922

The job succeeds, so I don't even need to look at the code - the changes will be the same as on master.
