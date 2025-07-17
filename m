From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: update oldestSupportedRelease to 2505
Date: Thu, 17 Jul 2025 11:42:47 +0000
Message-ID: <421510.c3083739214@nixpkgs.nixlore.dev>
In-Reply-To: <421510@nixpkgs.nixlore.dev>
References: <421510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421510#issuecomment-3083739214
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, the fact this PR is still a draft is an example of _why_ there is value in manually bumping the oldest supported release. If it was done automatically, it would have already happened, and the things blocking this PR would've broken.

We shouldn't have ticking time bomb warnings that can break Nixpkgs like this. CI should probably ensure that bumping the supported version won't break the tree, in advance.
