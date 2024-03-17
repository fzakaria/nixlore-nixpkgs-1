From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dipc: init at 1.0.0
Date: Sun, 17 Mar 2024 18:58:47 +0000
Message-ID: <296404.c2002578946@nixpkgs.nixlore.dev>
In-Reply-To: <296404@nixpkgs.nixlore.dev>
References: <296404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296404#issuecomment-2002578946
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you use `git push --force` it will update the existing PR (however, the old commits will disappear, so make sure everything is correct before you do)

the hard part is getting your local state setup properly, apparently this is doable with `git rebase -i`.  personally i always ended up doing things manually with `git format-patch` and `git am`

before trying to rebase, you can use `git branch -c` to create a backup of the pre-rebase branch.
