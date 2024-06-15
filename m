From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stash: 0.25.1 -> 0.26.1; add updateScript
Date: Sat, 15 Jun 2024 15:12:35 +0000
Message-ID: <318908.c2169863523@nixpkgs.nixlore.dev>
In-Reply-To: <318908@nixpkgs.nixlore.dev>
References: <318908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318908#issuecomment-2169863523
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PeterSchlangsen The PR that introduced the package is #316452. From the thread, it doesn't seem like anyone realized it was a competing PR, and that happens from time to time. There's no reason not to bring the other changes as well though, rebasing on top of the existing package. But this PR is orthogonal to this issue, I think the best place to bring up that discussion would be the PR with the module.
