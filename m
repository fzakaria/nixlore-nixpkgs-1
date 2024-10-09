From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve guidelines on commit separation
Date: Wed, 09 Oct 2024 19:56:30 +0000
Message-ID: <347586.c2403319825@nixpkgs.nixlore.dev>
In-Reply-To: <347586@nixpkgs.nixlore.dev>
References: <347586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347586#issuecomment-2403319825
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a start:

- Code formatting changes for large amounts of code should be in separate commits
  - This allows the commit to be added to .git-blame-ignore-revs (not required)
- Moving sufficiently large amounts of code or files should be done in a separate commit
  - Mixing moving of code with changes to them makes reviewing very hard
- Sufficiently large changes should be split up into smaller commits
  - It's hard to review too big changes
- Changes that influence derivations should be in separate commits
  - For easy reverting/bisecting
