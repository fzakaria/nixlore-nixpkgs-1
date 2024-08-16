From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testVersion: ignore echoed store paths
Date: Fri, 16 Aug 2024 15:33:52 +0000
Message-ID: <334995.c2293726637@nixpkgs.nixlore.dev>
In-Reply-To: <334995@nixpkgs.nixlore.dev>
References: <334995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334995#issuecomment-2293726637
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for spotting this issue @pbsds ! I opened https://github.com/NixOS/nixpkgs/pull/335142 and used the same `sed` expression and also updated `c3c` to use `versionCheckHook`. I also tested that my `versionCheckHook` for `c3c` detects the hash issue when I rebase the PR upon a revision before https://github.com/NixOS/nixpkgs/pull/334245 .
