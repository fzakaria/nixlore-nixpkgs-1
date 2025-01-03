From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11
Date: Fri, 03 Jan 2025 01:53:59 +0000
Message-ID: <370445.c2568600770@nixpkgs.nixlore.dev>
In-Reply-To: <370445@nixpkgs.nixlore.dev>
References: <370445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370445#issuecomment-2568600770
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we just do a treewide to remove all `apple-sdk_11`s and `darwinMinVersionHook`s ≤ 11.3? (No worries if you don’t feel like it, but it was on my to‐do list, so if you’re already doing this then maybe we can just knock it all out in one go. It’s not as big a job as it sounds like since a lot of the long tail of packages are still on the old pattern; those I can check my old branch for later.)

I can try doing that, if you'd like.
