From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crates-lsp: init at version 0.4.3
Date: Sun, 16 Nov 2025 13:52:53 +0000
Message-ID: <380675.c3538777864@nixpkgs.nixlore.dev>
In-Reply-To: <380675@nixpkgs.nixlore.dev>
References: <380675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380675#issuecomment-3538777864
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR conflicts with #442055 which has already been merged. I suggest to rebase onto the latest `master` to augment the package currently in nixpkgs.

That version lacks the skipping of tests on `x86_64-darwin` and I wonder whether this is an oversight or if the test failures have been corrected upstream.
