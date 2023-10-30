From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.objax: disable tests to fix build
Date: Mon, 30 Oct 2023 23:53:11 +0000
Message-ID: <264463.r1705241027@nixpkgs.nixlore.dev>
In-Reply-To: <264463@nixpkgs.nixlore.dev>
References: <264463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264463#pullrequestreview-1705241027
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd really prefer for us to debug and resolve the underlying duplicate packages issue. (I'm guessing it might have something to do with all the package overrides for tensorflow?)

But I think this PR is an improvement in the sense that it fixes the build and documents the problem in a code comment.

Reviewed-by: samuela <samuela@users.noreply.github.com>
