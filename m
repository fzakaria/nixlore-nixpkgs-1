From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldmud: various build fixes
Date: Thu, 20 Mar 2025 16:27:29 +0000
Message-ID: <360262.c2741033783@nixpkgs.nixlore.dev>
In-Reply-To: <360262@nixpkgs.nixlore.dev>
References: <360262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360262#issuecomment-2741033783
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At this point, the package won't build even with this PR. Probably some change in libxml2 triggered that.

@vcunat Indeed you are correct. Thanks for flagging.

I pushed two commits (one fixing the `libxml2` issue, and one fixing `ldmud-full` for `mariadb-connector-c`) and updated the PR description.
