From: "ilylily" <ilylily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: 0.24.2 -> 0.25.2
Date: Wed, 05 Nov 2025 19:54:49 +0000
Message-ID: <425169.c3493063399@nixpkgs.nixlore.dev>
In-Reply-To: <425169@nixpkgs.nixlore.dev>
References: <425169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425169#issuecomment-3493063399
X-GitHub-Login: ilylily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rather than ignoring the warning with compiler flags, it might be better to apply commit [`31df27c26e026f3d934759f0e7b3ff105e7bf74c`](https://git.sr.ht/~sircmpwn/harec/commit/31df27c26e026f3d934759f0e7b3ff105e7bf74c), as a patch. this commit silences a few gcc warnings with very minor code changes
