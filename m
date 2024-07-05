From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Node.js always builds as if cross-compiling
Date: Fri, 05 Jul 2024 12:54:51 +0000
Message-ID: <321847.c2210829271@nixpkgs.nixlore.dev>
In-Reply-To: <321847@nixpkgs.nixlore.dev>
References: <321847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321847#issuecomment-2210829271
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think this was fixed by #322799 since it still sets `{CC,CXX}_host` but from `configureScript`. I assume #220204 technically should make it so that Node.js package doesn’t need a compiler for the build platform (by using an emulator), but there are a few other PRs with Node.js package that I’d like to get reviewed and merged before focusing on this issue.
