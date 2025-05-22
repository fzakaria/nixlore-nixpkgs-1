From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ithc: unstable-2022-06-07 -> 0-unstable-2025-05-27
Date: Thu, 22 May 2025 12:16:56 +0000
Message-ID: <409130.c2901018535@nixpkgs.nixlore.dev>
In-Reply-To: <409130@nixpkgs.nixlore.dev>
References: <409130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409130#issuecomment-2901018535
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Friendly ping for lack of assigned reviewers: @aacebedo. Also check out related #409131.

TLDR is build is broken since kernel version 6.10. This PR updates to include the fix, the other just marks it as broken. Also, the package has been rolled into the linux-surface kernel.
