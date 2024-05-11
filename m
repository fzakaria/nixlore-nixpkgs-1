From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] github-runner: 2.315 -> 2.316.1
Date: Sat, 11 May 2024 16:22:10 +0000
Message-ID: <310119.c2105945754@nixpkgs.nixlore.dev>
In-Reply-To: <310119@nixpkgs.nixlore.dev>
References: <310119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310119#issuecomment-2105945754
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick, but usually when we're backporting a bump where an intervening  version has been "missed" we try to cherry-pick each intervening commit separately, with references to their respective master-branch commits. Here we've ended up with a commit with the message `.. 2.316.0 -> 2.316.1` that's actually bumping from 2.315.0 -> 2.316.1.
