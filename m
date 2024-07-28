From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sun, 28 Jul 2024 16:10:32 +0000
Message-ID: <330303.c2254568895@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2254568895
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The order of work/commits that has worked well for me for similar PRs is:

* version bump
* add support for darwin
* refactor & modernize

All in one PR. Th order of commits allows to split work/commits into separate PRs if the reviewers cannot decide "quickly" on a path forward. This has rarely happened in my experience.
