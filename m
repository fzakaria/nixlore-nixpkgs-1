From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: switch to NIXPKGS_CI specific variables
Date: Fri, 31 Jan 2025 12:02:42 +0000
Message-ID: <373935.c2627045751@nixpkgs.nixlore.dev>
In-Reply-To: <373935@nixpkgs.nixlore.dev>
References: <373935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373935#issuecomment-2627045751
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is not backported, this action now fails with (some?) backport PRs after they're merged:
- https://github.com/NixOS/nixpkgs/actions/runs/13072265877/job/36476313398
- https://github.com/NixOS/nixpkgs/actions/runs/13050020655/job/36408033875

I'm not really sure why this step runs?
