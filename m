From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] canon-cups-ufr2: fix color printing issues
Date: Mon, 05 Aug 2024 10:46:44 +0000
Message-ID: <332213.r2218672902@nixpkgs.nixlore.dev>
In-Reply-To: <332213@nixpkgs.nixlore.dev>
References: <332213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332213#pullrequestreview-2218672902
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR! I can confirm that the driver still builds and works for my setup (aarch64, iR1022). A couple small things however:

- My PR updating to 5.90 was merged in the meantime, so you'll have to update your commit.
- Please don't ignore all the extra stuff in the PR template and fill out what you did.
- Your commit message doesn't match the required form (last checkbox in the PR template). Split your changes in two commits, one with the package update (canon-cups-ufr2: 5.90 -> 6.00) and another with the fix.
