From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: format with nixfmt
Date: Thu, 23 May 2024 11:12:58 +0000
Message-ID: <313628.c2126847716@nixpkgs.nixlore.dev>
In-Reply-To: <313628@nixpkgs.nixlore.dev>
References: <313628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313628#issuecomment-2126847716
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde In our [team processes](https://github.com/NixOS/nixfmt/blob/master/team/README.md#processes) we document that non-trivial decisions need to be done by at least two team members, please honor that.

And indeed the RFC documents that formatting should [happen *before* the branch-off](https://github.com/NixOS/rfcs/blob/5d5eef7078284e5632d4eb11a06517681fff9aaf/rfcs/0166-nix-formatting.md?plain=1#L139), this wasn't honored either (Edit: it was, my fault).

It's definitely not great to have this much churn though, I wasn't aware of this, I wish the formatting team was pinged more for that.
