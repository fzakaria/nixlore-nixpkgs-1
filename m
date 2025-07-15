From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 15 Jul 2025 19:54:24 +0000
Message-ID: <395169.c3075308751@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-3075308751
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, my PR #423403 finally got into nixpkgs-unstable today, and the duplicate LC_RPATH problem is present in the distributed package.  Somehow the local build produced an emacs without problems (as reported not only by me, but by others on that PR...) while whatever is distributed from nixpkgs still has the problems.

We should probably reopen this issue (I cannot) and revert that PR?
