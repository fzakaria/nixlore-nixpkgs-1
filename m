From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: init darwin at 7.5.1
Date: Mon, 29 Apr 2024 13:12:05 +0000
Message-ID: <286188.c2082705710@nixpkgs.nixlore.dev>
In-Reply-To: <286188@nixpkgs.nixlore.dev>
References: <286188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286188#issuecomment-2082705710
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking again at the commits, you're breaking the [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).

> If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`. See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.

Just squash everything into first commit (89b5d0b40b61c6dcf9a75b4532b7e229b3a9a24a) and then reword it to `signal-desktop: init darwin at 7.5.1`
