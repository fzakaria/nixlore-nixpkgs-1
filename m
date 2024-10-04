From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `refs/tags/` from github release `meta.changelog` urls
Date: Fri, 04 Oct 2024 21:06:56 +0000
Message-ID: <338301.c2394620587@nixpkgs.nixlore.dev>
In-Reply-To: <338301@nixpkgs.nixlore.dev>
References: <338301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338301#issuecomment-2394620587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the point of this change? Is making the URLs a little nicer worth it?
EDIT: Sorry, I should have read the actual script. It doesn't change uses of `blob/${src.rev}` so this is an actual improvement.
