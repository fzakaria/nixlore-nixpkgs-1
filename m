From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-branchless: fix build
Date: Tue, 03 Sep 2024 07:06:37 +0000
Message-ID: <339023.r2276575375@nixpkgs.nixlore.dev>
In-Reply-To: <339023@nixpkgs.nixlore.dev>
References: <339023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339023#pullrequestreview-2276575375
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why are there tests that are not `_pty` or `_interactive` in there? These shouldn't fail.
