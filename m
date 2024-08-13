From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Tue, 13 Aug 2024 01:21:35 +0000
Message-ID: <334243.c2285166907@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2285166907
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexandru0-dev Using feature instead of `os_info::get().version()` looks better to me.  Let's wait and see if `driverkit` maintainers want this.  I see that you have opened an issue at `driverkit`.  Maybe also create a PR?

That being said, I do not think this PR has to be blocked by getting rid of `os_info::get().version()` though.

---

@bmanuel Do you forget to check the box of `Tested basic functionality of all binary files (usually in ./result/bin/)`?  After that is done, I can help with the merge.

@ofborg build kanata
