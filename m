From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goimports from gotools seems to depend on go at runtime in some cases.
Date: Tue, 18 Mar 2025 21:25:26 +0000
Message-ID: <390770.c2734769896@nixpkgs.nixlore.dev>
In-Reply-To: <390770@nixpkgs.nixlore.dev>
References: <390770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390770#issuecomment-2734769896
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not think of what can happen if `go` package is updated and goimports in gotools changes behavior, because nobody does when they use wrapProgram in other packages.

Any dependency added with wrapProgram to any package can be updated and change behavior of other programs that depend on it.

If someone can solve this problem upstream(in nixpkgs) better, I am all for it.
Suggestions to the PR are also welcome.
