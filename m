From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 22:38:25 +0000
Message-ID: <391407.c2741818954@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741818954
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a joke, right? Never have I ever experienced such an error. 

I have, many times in the past when working on larger (thousands of files) lsp-based projects in Emacs.

[The poll patch](https://lists.gnu.org/archive/html/help-gnu-emacs/2023-10/msg00027.html) is the better approach, but [some people](https://github.com/d12frosted/homebrew-emacs-plus/pull/746) report problems with its stability, so bumping `FD_SETSIZE` is the most practical approach for the time being, IMO.
