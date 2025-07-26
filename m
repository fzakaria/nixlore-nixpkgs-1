From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acl: unavailable for arm64-apple-darwin, breaking darwin-system build
Date: Sat, 26 Jul 2025 21:36:42 +0000
Message-ID: <425180.c3123409134@nixpkgs.nixlore.dev>
In-Reply-To: <425180@nixpkgs.nixlore.dev>
References: <425180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425180#issuecomment-3123409134
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note for future Googlers who may land on this issue: for me, it was `explain` that broke the build, instead of `xcp`, but just like OP's that was buried deep in the stack trace, with `acl` shining on top, so in your case the "mysterious" package could be something else entirely.
