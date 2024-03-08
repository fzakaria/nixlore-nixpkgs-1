From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudcompare: creation of .desktop entry
Date: Fri, 08 Mar 2024 17:24:03 +0000
Message-ID: <293291.c1986106594@nixpkgs.nixlore.dev>
In-Reply-To: <293291@nixpkgs.nixlore.dev>
References: <293291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293291#issuecomment-1986106594
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with the PR, but to avoid breaking the desktop environment and confusing users relying on `.desktop` files, would it be possible to create the desktop entry within this PR ? It's quite trivial to do.

You're right. I removed it because the .desktop entries were introduced in unstable but it's better to keep them.
I put them back.
