From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] linux-firmware: 20250506 -> 20250627
Date: Sun, 29 Jun 2025 09:49:32 +0000
Message-ID: <420777.c3016497681@nixpkgs.nixlore.dev>
In-Reply-To: <420777@nixpkgs.nixlore.dev>
References: <420777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420777#issuecomment-3016497681
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have different versions on the release branches than on master.

Also this doesn't seem to apply - this should have been cherry-picked, imho. The version *after* this PR is the same on master, AFAICT. You would have had to resolve conflicts, yes. But that still means `cherry-pick -x` is the right choice.
