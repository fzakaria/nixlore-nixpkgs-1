From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coppwr: init at 1.5.1
Date: Mon, 01 Apr 2024 13:01:19 +0000
Message-ID: <300649.c2029724392@nixpkgs.nixlore.dev>
In-Reply-To: <300649@nixpkgs.nixlore.dev>
References: <300649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300649#issuecomment-2029724392
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @chewblacka Huge thanks for you. It seems I did it!

Well done! Git rebase interactive is very useful. p.s. I think the maintainers commit should go first. You can use git rebase to reorder the commits. Same command as before `git rebase -i HEAD~3`, but this time move the maintainers commit from the bottom to the top (i.e. make it the first commit).
