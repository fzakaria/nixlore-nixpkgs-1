From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] linux-firmware: 20250506 -> 20250627
Date: Sun, 29 Jun 2025 10:27:47 +0000
Message-ID: <420777.c3016568871@nixpkgs.nixlore.dev>
In-Reply-To: <420777@nixpkgs.nixlore.dev>
References: <420777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420777#issuecomment-3016568871
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. My thought process is like this:
- The end result of the commit is the same - so it's "the same" commit - so cherry-pick with `-x`.
- Once you do it with `-x` the automated review will give a diff that immediately tells the full story: The "old" context lines differ, while the "new" lines are the same. This makes it obvious to reviewers that the only difference is due to resolving of conflicts, but not because any "change" (compared to the commit on master) was introduced.
