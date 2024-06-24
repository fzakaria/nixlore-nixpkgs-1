From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Mon, 24 Jun 2024 18:49:53 +0000
Message-ID: <316431.c2187196574@nixpkgs.nixlore.dev>
In-Reply-To: <316431@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#issuecomment-2187196574
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you. I incorporated the change requests. Can you give me a hint how I can squash the 3 commits into 2?

You can run `git reset HEAD~3` to undo the last 3 commits, but keep the changes. You can then create the two commits from there.
Follow the commit conventions I linked previously.
