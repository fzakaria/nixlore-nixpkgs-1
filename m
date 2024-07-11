From: "scotttrinh" <scotttrinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.3.0 -> 1.3.2
Date: Thu, 11 Jul 2024 17:19:50 +0000
Message-ID: <326341.c2223485072@nixpkgs.nixlore.dev>
In-Reply-To: <326341@nixpkgs.nixlore.dev>
References: <326341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326341#issuecomment-2223485072
X-GitHub-Login: scotttrinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj 

> Whenever adding the release/changelog information, add it to the body of git commit message. GitHub will automatically add it to the PR.

Thanks for the advice! I just followed the PR template provided here and went by the [last version bump PR](https://github.com/NixOS/nixpkgs/pull/325916) which mentioned the general flavor of the change from 1.2.1 -> 1.3.0, so I thought it would be helpful to outline what bug-fix like changes happened in 1.3.0 -> 1.3.2 since it's not immediately clear by looking at the commit list and the GitHub release doesn't include any information. But, there _is_ a changelog for the last two versions here: https://github.com/gleam-lang/gleam/blob/main/CHANGELOG.md, should I add that to the PR description?
