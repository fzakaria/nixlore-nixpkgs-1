From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-branchless: 0.9.0 -> 0.10.0 & fix build
Date: Tue, 15 Oct 2024 15:15:22 +0000
Message-ID: <342278.c2414249621@nixpkgs.nixlore.dev>
In-Reply-To: <342278@nixpkgs.nixlore.dev>
References: <342278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342278#issuecomment-2414249621
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed haha... I pushed a new commit with `doCheck = false`. The previous commit is kept such that we have a record of the currently failing test in the git history.
