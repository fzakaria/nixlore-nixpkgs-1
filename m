From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fix: use pyproject.toml specified version for dooit's textual
Date: Sun, 29 Sep 2024 04:02:17 +0000
Message-ID: <344344.r2335689196@nixpkgs.nixlore.dev>
In-Reply-To: <344344@nixpkgs.nixlore.dev>
References: <344344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344344#pullrequestreview-2335689196
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This would be the proper way of overriding the input, I would also remove the relaxed dependency since it will match what's expected.
