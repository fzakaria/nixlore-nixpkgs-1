From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovide: add missing cctools.libtool dependency
Date: Sat, 16 Nov 2024 08:12:45 +0000
Message-ID: <354914.c2480474262@nixpkgs.nixlore.dev>
In-Reply-To: <354914@nixpkgs.nixlore.dev>
References: <354914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354914#issuecomment-2480474262
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This is a simple Zero Hydra Failures fix to address a regression caused by changes in the Darwin build environment, which I’m one of the maintainers of. I felt confident that the fix is correct and updates the package to not be broken by the new Darwin build environment. If you have concerns about this PR, I’m sorry and let me know if there is anything I can do – note though that maintainership is not ownership and that it’s normal for packages across the tree to get updated quickly to fix issues caused by changes to the standard build environment.~~

(Edit: I should have checked the full context before posting this, sorry.)
