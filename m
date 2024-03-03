From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] squirreldisk: init at 0.3.4
Date: Sun, 03 Mar 2024 14:40:43 +0000
Message-ID: <291785.c1975184708@nixpkgs.nixlore.dev>
In-Reply-To: <291785@nixpkgs.nixlore.dev>
References: <291785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291785#issuecomment-1975184708
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao Thanks! I'm not sure how to merge my fix, yet. If I updated the original (merged) PR in unstable, would the automation pick up on that and update this PR as well?

No the fix would be only for release-23.11 (`--replace-fail` is available on master). You may open a new PR containing both the backport and the fix targeting release-23.11
