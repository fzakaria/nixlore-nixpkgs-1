From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytorch-lightning: 2.2.5 -> 2.3.3
Date: Tue, 09 Jul 2024 22:24:40 +0000
Message-ID: <325921.c2218834336@nixpkgs.nixlore.dev>
In-Reply-To: <325921@nixpkgs.nixlore.dev>
References: <325921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325921#issuecomment-2218834336
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's quite a big jump for the stable branch.

Looks like this is the PR: https://github.com/Lightning-AI/pytorch-lightning/pull/20039

If the patch is too huge or awkward, we might be able to just rm the relevant part of the tree ourselves.
